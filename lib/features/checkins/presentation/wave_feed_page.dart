import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habitwave/features/checkins/data/checkin_repository.dart';
import 'package:habitwave/features/checkins/domain/checkin.dart';
import 'package:habitwave/features/habits/domain/habit.dart';
import 'package:habitwave/features/waves/domain/wave.dart';
import 'package:habitwave/services/firestore_service.dart';
import 'package:habitwave/services/auth_service.dart';
import 'package:habitwave/app/theme/app_theme.dart';

class WaveFeedPage extends ConsumerStatefulWidget {
  final String? waveId;

  const WaveFeedPage({super.key, this.waveId});

  @override
  ConsumerState<WaveFeedPage> createState() => _WaveFeedPageState();
}

class _WaveFeedPageState extends ConsumerState<WaveFeedPage> {
  final _contentController = TextEditingController();
  final _valueController = TextEditingController();
  double _selectedValue = 1.0;

  @override
  void dispose() {
    _contentController.dispose();
    _valueController.dispose();
    super.dispose();
  }

  Future<void> _createCheckin(String habitId) async {
    if (_contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('내용을 입력해주세요')));
      return;
    }

    try {
      final repository = ref.read(checkinRepositoryProvider);
      final authService = ref.read(authServiceProvider);

      final checkin = Checkin(
        checkinId: '', // Firestore에서 자동 생성
        habitId: habitId,
        ownerId: authService.uid!,
        waveId: widget.waveId,
        content: _contentController.text.trim(),
        value: _selectedValue,
        createdAt: DateTime.now(),
      );

      await repository.createCheckin(checkin);

      if (mounted) {
        Navigator.of(context).pop();
        _contentController.clear();
        _valueController.clear();
        _selectedValue = 1.0;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('체크인이 등록되었습니다!')));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('체크인 등록 실패: $e')));
      }
    }
  }

  void _showCreateCheckinDialog(String habitId, String habitTitle) {
    _contentController.clear();
    _valueController.text = '1.0';
    _selectedValue = 1.0;

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('$habitTitle 체크인'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _contentController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: '오늘의 기록',
                    hintText: '오늘 어떻게 하셨나요?',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text('달성도: '),
                    Expanded(
                      child: Slider(
                        value: _selectedValue,
                        min: 0.0,
                        max: 10.0,
                        divisions: 10,
                        label: _selectedValue.toStringAsFixed(1),
                        onChanged: (value) {
                          setState(() {
                            _selectedValue = value;
                            _valueController.text = value.toStringAsFixed(1);
                          });
                        },
                      ),
                    ),
                    SizedBox(
                      width: 50,
                      child: TextField(
                        controller: _valueController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) {
                          final num = double.tryParse(value);
                          if (num != null && num >= 0.0 && num <= 10.0) {
                            setState(() {
                              _selectedValue = num;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('취소'),
              ),
              ElevatedButton(
                onPressed: () => _createCheckin(habitId),
                child: const Text('등록'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final checkinsAsync =
        widget.waveId != null
            ? ref.watch(waveCheckinsStreamProvider(widget.waveId!))
            : ref.watch(userCheckinsProvider);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: checkinsAsync.when(
        data: (checkins) {
          if (checkins.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.feed,
                    size: 80,
                    color: AppTheme.primaryColor.withOpacity(0.5),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    '아직 체크인이 없습니다',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '첫 번째 체크인을 기록해보세요!',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: checkins.length,
            itemBuilder: (context, index) {
              final checkin = checkins[index];
              return FutureBuilder<Habit?>(
                future: FirestoreService.instance.getHabit(checkin.habitId),
                builder: (context, habitSnapshot) {
                  final habit = habitSnapshot.data;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: AppTheme.primaryColor
                                    .withOpacity(0.1),
                                child: Icon(
                                  Icons.person,
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      habit?.title ?? '알 수 없는 습관',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      checkin.timeAgo,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall?.copyWith(
                                        color: AppTheme.textSecondaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: _getValueColor(checkin.value),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  checkin.displayValue,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (checkin.hasContent) ...[
                            const SizedBox(height: 12),
                            Text(
                              checkin.content!,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                          if (checkin.hasPhoto) ...[
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                checkin.photo!.thumbURL,
                                width: double.infinity,
                                height: 200,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: double.infinity,
                                    height: 200,
                                    color: Colors.grey[300],
                                    child: const Icon(
                                      Icons.image_not_supported,
                                      size: 50,
                                      color: Colors.grey,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                size: 16,
                                color: AppTheme.textSecondaryColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                checkin.location ?? '위치 없음',
                                style: Theme.of(
                                  context,
                                ).textTheme.bodySmall?.copyWith(
                                  color: AppTheme.textSecondaryColor,
                                ),
                              ),
                              const Spacer(),
                              if (checkin.hasWave)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '웨이브',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall?.copyWith(
                                      color: Colors.blue,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error:
            (error, stack) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Text(
                    '체크인을 불러오는데 실패했습니다',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    error.toString(),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
      ),
    );
  }

  Color _getValueColor(double value) {
    if (value >= 8.0) return Colors.green;
    if (value >= 6.0) return Colors.orange;
    if (value >= 4.0) return Colors.yellow[700]!;
    return Colors.red;
  }
}
