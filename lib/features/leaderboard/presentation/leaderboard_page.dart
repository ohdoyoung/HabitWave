import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habitwave/features/users/domain/user.dart';
import 'package:habitwave/services/firestore_service.dart';
import 'package:habitwave/app/theme/app_theme.dart';

class LeaderboardPage extends ConsumerStatefulWidget {
  const LeaderboardPage({super.key});

  @override
  ConsumerState<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends ConsumerState<LeaderboardPage> {
  String _selectedPeriod = 'weekly';
  String _selectedCategory = 'all';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Column(
        children: [
          // 카테고리 필터
          Container(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCategoryChip('all', '전체'),
                  const SizedBox(width: 8),
                  _buildCategoryChip('exercise', '운동'),
                  const SizedBox(width: 8),
                  _buildCategoryChip('study', '학습'),
                  const SizedBox(width: 8),
                  _buildCategoryChip('reading', '독서'),
                  const SizedBox(width: 8),
                  _buildCategoryChip('meditation', '명상'),
                ],
              ),
            ),
          ),

          // 리더보드 내용
          Expanded(
            child: FutureBuilder<List<User>>(
              future: _getLeaderboardData(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '리더보드를 불러오는데 실패했습니다',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          snapshot.error.toString(),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppTheme.textSecondaryColor),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                }

                final users = snapshot.data ?? [];

                if (users.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.emoji_events,
                          size: 80,
                          color: AppTheme.primaryColor.withOpacity(0.5),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          '아직 리더보드 데이터가 없습니다',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(color: AppTheme.textSecondaryColor),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '습관을 실천하고 순위에 올라보세요!',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppTheme.textSecondaryColor),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index];
                    final rank = index + 1;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: rank <= 3 ? 6 : 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Container(
                        decoration:
                            rank <= 3
                                ? BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  gradient: LinearGradient(
                                    colors: _getRankGradient(rank),
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                )
                                : null,
                        child: ListTile(
                          leading: _buildRankBadge(rank),
                          title: Row(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundColor: Colors.white.withOpacity(0.2),
                                backgroundImage:
                                    user.photoURL != null
                                        ? NetworkImage(user.photoURL!)
                                        : null,
                                child:
                                    user.photoURL == null
                                        ? Icon(
                                          Icons.person,
                                          color:
                                              rank <= 3
                                                  ? Colors.white
                                                  : AppTheme.primaryColor,
                                        )
                                        : null,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      user.displayNameOrEmail,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: rank <= 3 ? Colors.white : null,
                                      ),
                                    ),
                                    Text(
                                      '${_getRandomScore()}점',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium?.copyWith(
                                        color:
                                            rank <= 3
                                                ? Colors.white.withOpacity(0.8)
                                                : AppTheme.textSecondaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          trailing: _buildScoreChip(rank),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String category, String label) {
    final isSelected = _selectedCategory == category;

    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedCategory = category;
        });
      },
      backgroundColor: Colors.grey[200],
      selectedColor: AppTheme.primaryColor.withOpacity(0.2),
      labelStyle: TextStyle(
        color: isSelected ? AppTheme.primaryColor : Colors.black87,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _buildRankBadge(int rank) {
    if (rank <= 3) {
      return Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          shape: BoxShape.circle,
        ),
        child: Icon(_getRankIcon(rank), color: Colors.white, size: 24),
      );
    }

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          '$rank',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildScoreChip(int rank) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: rank <= 3 ? Colors.white.withOpacity(0.2) : Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        '${_getRandomScore()}점',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: rank <= 3 ? Colors.white : Colors.black87,
        ),
      ),
    );
  }

  IconData _getRankIcon(int rank) {
    switch (rank) {
      case 1:
        return Icons.emoji_events;
      case 2:
        return Icons.military_tech;
      case 3:
        return Icons.workspace_premium;
      default:
        return Icons.star;
    }
  }

  List<Color> _getRankGradient(int rank) {
    switch (rank) {
      case 1:
        return [Colors.amber[400]!, Colors.amber[600]!];
      case 2:
        return [Colors.grey[400]!, Colors.grey[600]!];
      case 3:
        return [Colors.orange[400]!, Colors.orange[600]!];
      default:
        return [Colors.white, Colors.white];
    }
  }

  String _getPeriodText(String period) {
    switch (period) {
      case 'daily':
        return '일간';
      case 'weekly':
        return '주간';
      case 'monthly':
        return '월간';
      default:
        return '주간';
    }
  }

  int _getRandomScore() {
    // TODO: 실제 점수 데이터로 교체
    return 1000 - (DateTime.now().millisecondsSinceEpoch % 1000);
  }

  Future<List<User>> _getLeaderboardData() async {
    // TODO: 실제 리더보드 데이터 가져오기
    // 현재는 더미 데이터 반환
    await Future.delayed(const Duration(seconds: 1));

    return [
      User(
        uid: '1',
        displayName: '김철수',
        email: 'kim@example.com',
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
      ),
      User(
        uid: '2',
        displayName: '이영희',
        email: 'lee@example.com',
        createdAt: DateTime.now().subtract(const Duration(days: 25)),
      ),
      User(
        uid: '3',
        displayName: '박민수',
        email: 'park@example.com',
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
      ),
      User(
        uid: '4',
        displayName: '정수진',
        email: 'jung@example.com',
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
      ),
      User(
        uid: '5',
        displayName: '최동현',
        email: 'choi@example.com',
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
    ];
  }
}
