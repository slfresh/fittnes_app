import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:fitness_app/core/theme/app_theme.dart';
import '../../data/providers/workout_providers.dart';
import '../../domain/entities/exercise_set.dart';
import '../../domain/entities/workout_draft.dart';
import '../../domain/entities/exercise.dart';

extension PaddingX on Widget? {
  Widget paddingSymmetric({double horizontal = 0, double vertical = 0}) =>
      Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
        child: this ?? const SizedBox.shrink(),
      );
}

class WorkoutBuilderScreen extends ConsumerStatefulWidget {
  const WorkoutBuilderScreen({super.key});

  @override
  ConsumerState<WorkoutBuilderScreen> createState() => _WorkoutBuilderScreenState();
}

class _WorkoutBuilderScreenState extends ConsumerState<WorkoutBuilderScreen> {
  late final TextEditingController _focusController;
  late final TextEditingController _notesController;
  DateTime? _scheduledAt;
  bool _scheduleDialogActive = false;

  @override
  void initState() {
    super.initState();
    final draft = ref.read(workoutDraftControllerProvider);
    _focusController = TextEditingController(text: draft.focus);
    _notesController = TextEditingController(text: draft.notes ?? '');
    _scheduledAt = draft.scheduledAt;
  }

  @override
  void dispose() {
    _focusController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<WorkoutDraft>(workoutDraftControllerProvider, (previous, next) {
      if (!mounted) return;
      if (_focusController.text != next.focus) {
        _focusController
          ..text = next.focus
          ..selection = TextSelection.collapsed(offset: next.focus.length);
      }
      final notesValue = next.notes ?? '';
      if (_notesController.text != notesValue) {
        _notesController
          ..text = notesValue
          ..selection = TextSelection.collapsed(offset: notesValue.length);
      }
      if (_scheduledAt != next.scheduledAt) {
        setState(() => _scheduledAt = next.scheduledAt);
      }
    });

    final draft = ref.watch(workoutDraftControllerProvider);
    final controller = ref.read(workoutDraftControllerProvider.notifier);
    final exercisesAsync = ref.watch(availableExercisesProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Plan Workout'),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Draft saving will be available soon.'),
                ),
              );
            },
            child: const Text('Save Draft'),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF121B25), Color(0xFF0B111A)],
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight - 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Create your session', style: theme.textTheme.headlineMedium),
                    const SizedBox(height: 12),
                    Text(
                      'Pick exercises, log sets, and tailor rest intervals—the more data you track, the stronger your insights.',
                      style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 24),
                    _BuilderStepper(currentStep: _currentStep(draft)),
                    const SizedBox(height: 24),
                    _SessionDetailsCard(
                      focusController: _focusController,
                      notesController: _notesController,
                      scheduledAt: draft.scheduledAt ?? _scheduledAt,
                      theme: theme,
                      onFocusChanged: (value) => controller.updateFocus(value.trim()),
                      onNotesChanged: (value) =>
                          controller.updateNotes(value.trim().isEmpty ? null : value.trim()),
                      onSchedulePressed: () => _setSchedule(controller),
                      onClearSchedule: () {
                        setState(() => _scheduledAt = null);
                        controller.scheduleAt(null);
                      },
                    ),
                    const SizedBox(height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Exercises', style: theme.textTheme.titleLarge),
                        Text(
                          '${draft.entries.length} selected',
                          style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (draft.entries.isEmpty)
                      const _ExerciseListPlaceholder()
                    else
                      Column(
                        children: [
                          for (final entry in draft.entries)
                            _ExerciseCard(
                              entry: entry,
                              onRemove: () => controller.removeExercise(entry.exercise.id),
                              onAddSet: () {
                                final newSet = ExerciseSet(
                                  id: -DateTime.now().microsecondsSinceEpoch,
                                  workoutExerciseId: entry.exercise.id,
                                  setNumber: entry.sets.length + 1,
                                  createdAt: DateTime.now(),
                                );
                                controller.addSet(entry.exercise.id, newSet);
                              },
                              onUpdateSet: (index, weight, reps, duration, notes) {
                                controller.updateSetMetrics(
                                  exerciseId: entry.exercise.id,
                                  setIndex: index,
                                  weightKg: weight,
                                  reps: reps,
                                  durationSeconds: duration,
                                  notes: notes,
                                );
                              },
                              onDeleteSet: (index) => controller.removeSet(entry.exercise.id, index),
                            ),
                        ],
                      ),
                    const SizedBox(height: 28),
                    FilledButton.icon(
                      onPressed: exercisesAsync.isLoading
                          ? null
                          : () => _openExercisePicker(controller),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                      ),
                      icon: exercisesAsync.isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : const Icon(Icons.add_rounded),
                      label: const Text('Add exercise'),
                    ),
                    exercisesAsync.when(
                      data: (exercises) => exercises.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.only(top: 12),
                              child: Text(
                                'No exercises found in your library yet. Add some in Supabase to start building sessions.',
                                style: TextStyle(color: AppColors.textSecondary),
                              ),
                            )
                          : const SizedBox.shrink(),
                      loading: () => const SizedBox.shrink(),
                      error: (error, stack) => Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(
                          'Couldn\'t load exercises: $error',
                          style: theme.textTheme.bodySmall?.copyWith(color: AppColors.error),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _openExercisePicker(WorkoutDraftController controller) async {
    try {
      if (!mounted) return;
      
      // Read all necessary data BEFORE showing the modal
      final exercises = await ref.read(availableExercisesProvider.future);
      if (!mounted) return;
      
      // Get the current draft entries BEFORE the modal
      final currentDraftEntries = ref.read(workoutDraftControllerProvider).entries;
      
      if (exercises.isEmpty) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No exercises available yet. Add some in Supabase.')),
        );
        return;
      }

      if (!mounted) return;
      
      // Now show the modal with all data already available
      await showModalBottomSheet<void>(
        context: context,
        backgroundColor: AppColors.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (modalContext) {
          return ExercisePickerModal(
            key: UniqueKey(),
            exercises: exercises,
            currentDraftEntries: currentDraftEntries,
            onExerciseSelected: (exercise) {
              controller.addExercise(exercise);
              Navigator.of(modalContext).pop();
            },
          );
        },
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load exercises: $error')),
      );
    }
  }

  int _currentStep(WorkoutDraft draft) {
    var step = 1;
    if (draft.focus.trim().isNotEmpty || (draft.notes ?? '').trim().isNotEmpty || draft.scheduledAt != null) {
      step = 1;
    }
    if (draft.entries.isNotEmpty) {
      step = 2;
      if (draft.entries.any((entry) => entry.sets.isNotEmpty)) {
        step = 3;
        final hasReviewReady =
            (draft.focus.trim().isNotEmpty) && ((draft.scheduledAt ?? _scheduledAt) != null);
        if (hasReviewReady) {
          step = 4;
        }
      }
    }
    return step;
  }

  Future<void> _setSchedule(WorkoutDraftController controller) async {
    if (_scheduleDialogActive || !mounted) return;
    setState(() => _scheduleDialogActive = true);
    try {
      final now = DateTime.now();
      final firstDate = DateTime(now.year, now.month, now.day);
      final initialDate = _scheduledAt ?? firstDate;

      final pickedDate = await showDatePicker(
        context: context,
        initialDate: initialDate.isBefore(firstDate) ? firstDate : initialDate,
        firstDate: firstDate,
        lastDate: now.add(const Duration(days: 365)),
      );
      if (pickedDate == null || !mounted) return;

      final initialTime = TimeOfDay.fromDateTime(_scheduledAt ?? now);
      final pickedTime = await showTimePicker(
        context: context,
        initialTime: initialTime,
      );
      if (pickedTime == null || !mounted) return;

      final scheduled = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );

      setState(() => _scheduledAt = scheduled);
      controller.scheduleAt(scheduled);
      
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Session scheduled for ${DateFormat('MMM d, HH:mm').format(scheduled)}')),
      );
    } finally {
      if (mounted) {
        setState(() => _scheduleDialogActive = false);
      } else {
        _scheduleDialogActive = false;
      }
    }
  }
}

// New modal widget to handle its own state
class ExercisePickerModal extends StatelessWidget {
  const ExercisePickerModal({
    super.key,
    required this.exercises,
    required this.currentDraftEntries,
    required this.onExerciseSelected,
  });

  final List<Exercise> exercises;
  final List<WorkoutDraftEntry> currentDraftEntries;
  final void Function(Exercise) onExerciseSelected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 4,
            width: 42,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              children: [
                Text('Choose exercise', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: exercises.length,
              itemBuilder: (itemContext, index) {
                final exercise = exercises[index];
                final alreadyAdded =
                    currentDraftEntries.any((entry) => entry.exercise.id == exercise.id);
                return ListTile(
                  title: Text(exercise.name),
                  subtitle: exercise.muscleGroup != null
                      ? Text(
                          exercise.muscleGroup!,
                          style: Theme.of(itemContext)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.textSecondary),
                        )
                      : null,
                  trailing: Icon(
                    alreadyAdded ? Icons.check_circle_rounded : Icons.add_circle_outline_rounded,
                    color: alreadyAdded ? AppColors.success : AppColors.primary,
                  ),
                  onTap: alreadyAdded
                      ? null
                      : () => onExerciseSelected(exercise),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _BuilderStepper extends StatelessWidget {
  const _BuilderStepper({required this.currentStep});

  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final steps = const ['Session', 'Exercises', 'Sets', 'Review'];
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (int i = 0; i < steps.length; i++)
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: i <= currentStep - 1 ? AppColors.primary : AppColors.surfaceLight,
                      child: Text('${i + 1}', style: theme.textTheme.labelLarge?.copyWith(color: Colors.white)),
                    ),
                    if (i != steps.length - 1)
                      Expanded(
                        child: Container(
                          height: 2,
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          color: i < currentStep - 1 ? AppColors.primary : AppColors.surfaceLight,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  steps[i],
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: i <= currentStep - 1 ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _ExerciseListPlaceholder extends StatelessWidget {
  const _ExerciseListPlaceholder();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.surfaceLight),
      ),
      child: Column(
        children: [
          Icon(Icons.fitness_center_rounded, color: AppColors.secondary.withValues(alpha: 0.7), size: 42),
          const SizedBox(height: 12),
          Text(
            'No exercises added yet',
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 6),
          Text(
            'Add compound lifts, accessory work, or mobility blocks to build a powerful routine.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _SessionDetailsCard extends StatelessWidget {
  const _SessionDetailsCard({
    required this.focusController,
    required this.notesController,
    required this.scheduledAt,
    required this.theme,
    required this.onFocusChanged,
    required this.onNotesChanged,
    required this.onSchedulePressed,
    required this.onClearSchedule,
  });

  final TextEditingController focusController;
  final TextEditingController notesController;
  final DateTime? scheduledAt;
  final ThemeData theme;
  final ValueChanged<String> onFocusChanged;
  final ValueChanged<String> onNotesChanged;
  final VoidCallback onSchedulePressed;
  final VoidCallback onClearSchedule;

  @override
  Widget build(BuildContext context) {
    final scheduleText = scheduledAt != null
        ? DateFormat('EEE, MMM d · HH:mm').format(scheduledAt!)
        : 'No schedule set';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.surfaceLight),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 18,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Session Details', style: theme.textTheme.titleLarge),
                    const SizedBox(height: 6),
                    Text(
                      'Capture the focus, mindset, and timing so we can build a powerful plan.',
                      style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Clear schedule',
                onPressed: scheduledAt == null ? null : onClearSchedule,
                icon: const Icon(Icons.restart_alt_rounded),
              ),
            ],
          ),
          const SizedBox(height: 18),
          TextFormField(
            controller: focusController,
            onChanged: onFocusChanged,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Session focus',
              hintText: 'Strength, endurance, recovery…',
              prefixIcon: Icon(Icons.flag_rounded),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: notesController,
            onChanged: onNotesChanged,
            decoration: const InputDecoration(
              labelText: 'Notes',
              hintText: 'Add cues or goals for the session',
              prefixIcon: Icon(Icons.edit_note_rounded),
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.surfaceLight),
            ),
            child: Row(
              children: [
                const Icon(Icons.alarm_rounded, color: AppColors.accent),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Schedule',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        scheduleText,
                        style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                FilledButton.tonalIcon(
                  onPressed: onSchedulePressed,
                  icon: const Icon(Icons.schedule_rounded),
                  label: Text(scheduledAt == null ? 'Set time' : 'Change'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  const _ExerciseCard({
    required this.entry,
    required this.onRemove,
    required this.onAddSet,
    required this.onUpdateSet,
    required this.onDeleteSet,
  });

  final WorkoutDraftEntry entry;
  final VoidCallback onRemove;
  final VoidCallback onAddSet;
  final void Function(int index, double? weight, int? reps, int? duration, String? notes) onUpdateSet;
  final void Function(int index) onDeleteSet;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muscleGroup = entry.exercise.muscleGroup;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(entry.exercise.name, style: theme.textTheme.titleMedium),
                      if (muscleGroup != null && muscleGroup.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          muscleGroup,
                          style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
                        ),
                      ],
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Remove exercise',
                  onPressed: onRemove,
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (entry.sets.isEmpty)
              _EmptySetsPlaceholder(onAddSet: onAddSet)
            else
              Column(
                children: [
                  for (var i = 0; i < entry.sets.length; i++)
                    _SetTile(
                      set: entry.sets[i],
                      index: i,
                      onEdit: () => _openSetEditor(context, entry.sets[i], i),
                      onDelete: () => onDeleteSet(i),
                    ),
                  TextButton.icon(
                    onPressed: onAddSet,
                    icon: const Icon(Icons.add_circle_outline_rounded),
                    label: const Text('Add set'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _openSetEditor(BuildContext context, ExerciseSet set, int index) async {
    final weightController = TextEditingController(text: set.weightKg?.toString() ?? '');
    final repsController = TextEditingController(text: set.reps?.toString() ?? '');
    final durationController = TextEditingController(text: set.durationSeconds?.toString() ?? '');
    final notesController = TextEditingController(text: set.notes ?? '');

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final inset = MediaQuery.of(context).viewInsets.bottom;
        return Padding(
          padding: EdgeInsets.only(bottom: inset),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Edit set ${index + 1}', style: Theme.of(context).textTheme.titleLarge),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _SetField(
                  controller: weightController,
                  label: 'Weight (kg)',
                  hint: 'Optional',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 14),
                _SetField(
                  controller: repsController,
                  label: 'Reps',
                  hint: 'Optional',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 14),
                _SetField(
                  controller: durationController,
                  label: 'Duration (sec)',
                  hint: 'Optional',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: notesController,
                  decoration: const InputDecoration(
                    labelText: 'Notes',
                    hintText: 'Add rest or tempo cues',
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      final weight = double.tryParse(weightController.text.trim());
                      final reps = int.tryParse(repsController.text.trim());
                      final duration = int.tryParse(durationController.text.trim());
                      final notes = notesController.text.trim().isEmpty ? null : notesController.text.trim();
                      onUpdateSet(index, weight, reps, duration, notes);
                      Navigator.of(context).pop();
                    },
                    child: const Text('Save'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _EmptySetsPlaceholder extends StatelessWidget {
  const _EmptySetsPlaceholder({required this.onAddSet});

  final VoidCallback onAddSet;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(Icons.fiber_new_rounded, color: AppColors.primaryVariant),
          const SizedBox(height: 12),
          Text(
            'No sets yet',
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: 4),
          Text(
            'Add working sets, warm-ups, or intervals to this movement.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: onAddSet,
            icon: const Icon(Icons.add_circle_outline_rounded),
            label: const Text('Add first set'),
          ),
        ],
      ),
    );
  }
}

class _SetTile extends StatelessWidget {
  const _SetTile({
    required this.set,
    required this.index,
    required this.onEdit,
    required this.onDelete,
  });

  final ExerciseSet set;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final detailsParts = <String>[];
    if (set.weightKg != null) {
      final weight = set.weightKg!;
      final display = weight == weight.roundToDouble()
          ? weight.toStringAsFixed(0)
          : weight.toStringAsFixed(1);
      detailsParts.add('$display kg');
    }
    if (set.reps != null) {
      detailsParts.add('${set.reps} reps');
    }
    if (set.durationSeconds != null) {
      detailsParts.add('${set.durationSeconds}s');
    }
    final details = detailsParts.join(' · ');

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.surfaceLight),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.primary.withValues(alpha: 0.2),
            child: Text('${index + 1}', style: theme.textTheme.labelLarge),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Set ${index + 1}', style: theme.textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(
                  details.isEmpty ? 'Tap edit to add details' : details,
                  style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
                ),
                if (set.notes != null && set.notes!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    set.notes!,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            tooltip: 'Edit set',
            onPressed: onEdit,
            icon: const Icon(Icons.edit_rounded),
          ),
          IconButton(
            tooltip: 'Remove set',
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline_rounded),
          ),
        ],
      ),
    );
  }
}

class _SetField extends StatelessWidget {
  const _SetField({
    required this.controller,
    required this.label,
    required this.hint,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
      ),
    );
  }
}