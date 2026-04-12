import 'package:flutter/material.dart';
import '../widgets/result_box.dart';

class PlanResultScreen extends StatefulWidget {
  final String subject;
  final String remainingTopics;
  final String topicsPerDay;
  final String sessionsPerDay;
  final String availableMinutes;
  final String statusMessage;
  final String motivationText;

  const PlanResultScreen({
    super.key,
    required this.subject,
    required this.remainingTopics,
    required this.topicsPerDay,
    required this.sessionsPerDay,
    required this.availableMinutes,
    required this.statusMessage,
    required this.motivationText,
  });

  @override
  State<PlanResultScreen> createState() => _PlanResultScreenState();
}

class _PlanResultScreenState extends State<PlanResultScreen> {
  final TextEditingController _day1Controller = TextEditingController();
  final TextEditingController _day2Controller = TextEditingController();
  final TextEditingController _day3Controller = TextEditingController();
  final TextEditingController _day4Controller = TextEditingController();
  final TextEditingController _day5Controller = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _day1Controller.dispose();
    _day2Controller.dispose();
    _day3Controller.dispose();
    _day4Controller.dispose();
    _day5Controller.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _savePlan() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Your custom study session plan is ready.'),
      ),
    );
  }

  Widget _buildScheduleField({
    required String label,
    required String hint,
    required TextEditingController controller,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        maxLines: 2,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Your Study Plan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 950),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF4F46E5),
                          Color(0xFF7C3AED),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.subject,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Here is your generated summary. You can also write your own study schedule below.',
                          style: TextStyle(
                            color: Colors.white,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Generated Plan Summary',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ResultBox(
                          title: 'Remaining Topics',
                          value: widget.remainingTopics,
                          icon: Icons.assignment_outlined,
                        ),
                        const SizedBox(height: 12),
                        ResultBox(
                          title: 'Topics Per Day',
                          value: widget.topicsPerDay,
                          icon: Icons.trending_up_rounded,
                        ),
                        const SizedBox(height: 12),
                        ResultBox(
                          title: 'Sessions Per Day',
                          value: widget.sessionsPerDay,
                          icon: Icons.timelapse_rounded,
                        ),
                        const SizedBox(height: 12),
                        ResultBox(
                          title: 'Available Minutes Per Day',
                          value: widget.availableMinutes,
                          icon: Icons.schedule_rounded,
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF7E8),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            widget.statusMessage,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              height: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFFAF4),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            widget.motivationText,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Write Your Own Study Session Schedule',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Use the generated plan, then organize your own sessions for each day.',
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildScheduleField(
                          label: 'Day 1',
                          hint: 'Example: Chapter 1, 5:00 PM - 6:00 PM',
                          controller: _day1Controller,
                        ),
                        _buildScheduleField(
                          label: 'Day 2',
                          hint: 'Example: Chapter 2 + revision',
                          controller: _day2Controller,
                        ),
                        _buildScheduleField(
                          label: 'Day 3',
                          hint: 'Example: Solve exercises and review notes',
                          controller: _day3Controller,
                        ),
                        _buildScheduleField(
                          label: 'Day 4',
                          hint: 'Example: Practice questions',
                          controller: _day4Controller,
                        ),
                        _buildScheduleField(
                          label: 'Day 5',
                          hint: 'Example: Full revision session',
                          controller: _day5Controller,
                        ),
                        TextField(
                          controller: _notesController,
                          maxLines: 4,
                          decoration: InputDecoration(
                            labelText: 'Extra Notes',
                            hintText:
                                'Write reminders, weak topics, or exam notes',
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: _savePlan,
                            icon: const Icon(Icons.save_alt_rounded),
                            label: const Text('Save Session Plan'),
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}