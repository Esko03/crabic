import 'package:flutter/material.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/glass_app_bar.dart';
import '../../theme/app_theme.dart';
import '../../models/practice_module.dart';

class PracticeModulesScreen extends StatefulWidget {
  const PracticeModulesScreen({super.key});

  @override
  State<PracticeModulesScreen> createState() => _PracticeModulesScreenState();
}

class _PracticeModulesScreenState extends State<PracticeModulesScreen> {
  String _selectedCategory = 'All';
  
  final List<PracticeModule> _modules = [
    PracticeModule(
      id: '1',
      title: 'Listening - Academic Lecture',
      category: 'Listening',
      level: 'Intermediate',
      duration: 30,
      difficulty: 3,
      isCompleted: false,
      progress: 0.65,
    ),
    PracticeModule(
      id: '2',
      title: 'Reading - Academic Text',
      category: 'Reading',
      level: 'Advanced',
      duration: 45,
      difficulty: 4,
      isCompleted: false,
      progress: 0.40,
    ),
    PracticeModule(
      id: '3',
      title: 'Writing Task 1 - Graph Description',
      category: 'Writing',
      level: 'Beginner',
      duration: 20,
      difficulty: 2,
      isCompleted: true,
      progress: 1.0,
    ),
    PracticeModule(
      id: '4',
      title: 'Speaking Part 1 - Introduction',
      category: 'Speaking',
      level: 'Beginner',
      duration: 15,
      difficulty: 2,
      isCompleted: false,
      progress: 0.0,
    ),
  ];
  
  @override
  Widget build(BuildContext context) {
    final filteredModules = _selectedCategory == 'All'
        ? _modules
        : _modules.where((m) => m.category == _selectedCategory).toList();
    
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            GlassAppBar(
              title: 'Practice',
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.of(context).pop(),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {},
                ),
              ],
            ),
            
            // Category tabs
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  _buildCategoryChip('All'),
                  _buildCategoryChip('Listening'),
                  _buildCategoryChip('Reading'),
                  _buildCategoryChip('Writing'),
                  _buildCategoryChip('Speaking'),
                ],
              ),
            ),
            
            // Module list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: filteredModules.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildModuleCard(filteredModules[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildCategoryChip(String category) {
    final isSelected = _selectedCategory == category;
    
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedCategory = category;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.primaryOrange
                : AppTheme.glassWhite,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected
                  ? AppTheme.primaryOrange
                  : AppTheme.glassBorder,
            ),
          ),
          child: Text(
            category,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isSelected ? Colors.white : AppTheme.textPrimary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildModuleCard(PracticeModule module) {
    return GlassCard(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(module.category).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      _getCategoryIcon(module.category),
                      color: _getCategoryColor(module.category),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          module.title,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            _buildInfoChip(module.level, Icons.signal_cellular_alt),
                            const SizedBox(width: 8),
                            _buildInfoChip('${module.duration} min', Icons.access_time),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (module.isCompleted)
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.successGreen.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: AppTheme.successGreen,
                        size: 20,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    'Difficulty:',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(width: 8),
                  ...List.generate(
                    5,
                    (index) => Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: Icon(
                        Icons.circle,
                        size: 8,
                        color: index < module.difficulty
                            ? AppTheme.primaryOrange
                            : AppTheme.neutralGray,
                      ),
                    ),
                  ),
                ],
              ),
              if (module.progress > 0 && !module.isCompleted) ...[
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: module.progress,
                  backgroundColor: AppTheme.neutralGray,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppTheme.primaryOrange,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${(module.progress * 100).toInt()}% Complete',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildInfoChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.neutralGray,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppTheme.textSecondary),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
  
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Listening':
        return Icons.headphones;
      case 'Reading':
        return Icons.menu_book;
      case 'Writing':
        return Icons.edit;
      case 'Speaking':
        return Icons.mic;
      default:
        return Icons.school;
    }
  }
  
  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Listening':
        return Colors.blue;
      case 'Reading':
        return Colors.green;
      case 'Writing':
        return Colors.purple;
      case 'Speaking':
        return AppTheme.primaryOrange;
      default:
        return AppTheme.primaryOrange;
    }
  }
}
