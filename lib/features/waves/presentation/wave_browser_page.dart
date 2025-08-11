import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habitwave/features/waves/domain/wave.dart';
import 'package:habitwave/services/firestore_service.dart';
import 'package:habitwave/services/auth_service.dart';
import 'package:habitwave/app/theme/app_theme.dart';

class WaveBrowserPage extends ConsumerStatefulWidget {
  const WaveBrowserPage({super.key});

  @override
  ConsumerState<WaveBrowserPage> createState() => _WaveBrowserPageState();
}

class _WaveBrowserPageState extends ConsumerState<WaveBrowserPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedWindow = 'daily';
  String _selectedTopic = '운동';

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _createWave() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final authService = ref.read(authServiceProvider);

      final now = DateTime.now();
      final endAt = _getEndDate(now, _selectedWindow);

      final wave = Wave(
        waveId: '', // Firestore에서 자동 생성
        groupId: 'default', // TODO: 그룹 기능 구현
        window: _selectedWindow,
        startAt: now,
        endAt: endAt,
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim(),
        topic: _selectedTopic,
        createdAt: now,
      );

      await FirestoreService.instance.createWave(wave);

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('웨이브가 생성되었습니다!')));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('웨이브 생성 실패: $e')));
      }
    }
  }

  DateTime _getEndDate(DateTime start, String window) {
    switch (window) {
      case 'daily':
        return start.add(const Duration(days: 1));
      case 'weekly':
        return start.add(const Duration(days: 7));
      case 'monthly':
        return DateTime(start.year, start.month + 1, start.day);
      default:
        return start.add(const Duration(days: 1));
    }
  }

  void _showCreateWaveDialog() {
    _nameController.clear();
    _descriptionController.clear();
    _selectedWindow = 'daily';
    _selectedTopic = '운동';

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('새 웨이브 만들기'),
            content: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: '웨이브 이름',
                        hintText: '예: 매일 운동하기',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return '웨이브 이름을 입력해주세요';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _descriptionController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: '설명',
                        hintText: '웨이브에 대한 설명을 입력하세요',
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: _selectedWindow,
                      decoration: const InputDecoration(labelText: '기간'),
                      items: const [
                        DropdownMenuItem(value: 'daily', child: Text('일간')),
                        DropdownMenuItem(value: 'weekly', child: Text('주간')),
                        DropdownMenuItem(value: 'monthly', child: Text('월간')),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedWindow = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: _selectedTopic,
                      decoration: const InputDecoration(labelText: '주제'),
                      items: const [
                        DropdownMenuItem(value: '운동', child: Text('운동')),
                        DropdownMenuItem(value: '학습', child: Text('학습')),
                        DropdownMenuItem(value: '독서', child: Text('독서')),
                        DropdownMenuItem(value: '명상', child: Text('명상')),
                        DropdownMenuItem(value: '기타', child: Text('기타')),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedTopic = value!;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('취소'),
              ),
              ElevatedButton(onPressed: _createWave, child: const Text('생성')),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('웨이브 브라우저'),
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showCreateWaveDialog,
          ),
        ],
      ),
      body: FutureBuilder<List<Wave>>(
        future: FirestoreService.instance.getPublicWaves(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Text(
                    '웨이브를 불러오는데 실패했습니다',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    snapshot.error.toString(),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          final waves = snapshot.data ?? [];

          if (waves.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.waves,
                    size: 80,
                    color: AppTheme.primaryColor.withOpacity(0.5),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    '아직 웨이브가 없습니다',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '첫 번째 웨이브를 만들어보세요!',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton.icon(
                    onPressed: _showCreateWaveDialog,
                    icon: const Icon(Icons.add),
                    label: const Text('웨이브 만들기'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: waves.length,
            itemBuilder: (context, index) {
              final wave = waves[index];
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
                          Expanded(
                            child: Text(
                              wave.displayName,
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _getWindowColor(wave.window),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              wave.displayWindow,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (wave.description != null &&
                          wave.description!.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          wave.description!,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: AppTheme.textSecondaryColor),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(
                            _getTopicIcon(wave.topic ?? '기타'),
                            size: 16,
                            color: AppTheme.textSecondaryColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            wave.topic ?? '기타',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppTheme.textSecondaryColor),
                          ),
                          const Spacer(),
                          Text(
                            '${wave.memberCount ?? 0}/${wave.capacity}명',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppTheme.textSecondaryColor),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: LinearProgressIndicator(
                              value: wave.progress,
                              backgroundColor: Colors.grey[300],
                              valueColor: AlwaysStoppedAnimation<Color>(
                                wave.isOngoing
                                    ? AppTheme.primaryColor
                                    : Colors.grey,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            '${(wave.progress * 100).toInt()}%',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Text(
                            _getStatusText(wave),
                            style: Theme.of(
                              context,
                            ).textTheme.bodySmall?.copyWith(
                              color: _getStatusColor(wave),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          if (wave.isOngoing)
                            ElevatedButton(
                              onPressed: () => _joinWave(wave),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.primaryColor,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                              ),
                              child: const Text('참여하기'),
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
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreateWaveDialog,
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _joinWave(Wave wave) async {
    try {
      final authService = ref.read(authServiceProvider);
      final userId = authService.uid;

      if (userId == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('로그인이 필요합니다')));
        return;
      }

      // TODO: 실제 웨이브 참여 로직 구현
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('웨이브에 참여했습니다!')));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('웨이브 참여 실패: $e')));
    }
  }

  Color _getWindowColor(String window) {
    switch (window) {
      case 'daily':
        return Colors.blue;
      case 'weekly':
        return Colors.green;
      case 'monthly':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  IconData _getTopicIcon(String topic) {
    switch (topic) {
      case '운동':
        return Icons.fitness_center;
      case '학습':
        return Icons.school;
      case '독서':
        return Icons.book;
      case '명상':
        return Icons.self_improvement;
      default:
        return Icons.category;
    }
  }

  String _getStatusText(Wave wave) {
    if (wave.isUpcoming) return '시작 예정';
    if (wave.isOngoing) return '진행 중';
    if (wave.isEnded) return '종료됨';
    return '알 수 없음';
  }

  Color _getStatusColor(Wave wave) {
    if (wave.isUpcoming) return Colors.blue;
    if (wave.isOngoing) return Colors.green;
    if (wave.isEnded) return Colors.grey;
    return Colors.grey;
  }
}
