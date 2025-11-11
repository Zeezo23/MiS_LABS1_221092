import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  List<Exam> get exams => [
    Exam(
      subjectName: 'Структурно програмирање',
      dateTime: DateTime(2026, 2, 10, 9, 0),
      rooms: ['ТМФ 138', '200б'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2026, 2, 12, 11, 0),
      rooms: ['200аб'],
    ),
    Exam(
      subjectName: 'Оперативни системи',
      dateTime: DateTime(2026, 2, 15, 9, 30),
      rooms: ['215', '117'],
    ),
    Exam(
      subjectName: 'Мобилни информациски системи',
      dateTime: DateTime(2025, 1, 28, 10, 0),
      rooms: ['117'],
    ),
    Exam(
      subjectName: 'Компјутерски мрежи',
      dateTime: DateTime(2026, 2, 18, 8, 0),
      rooms: ['215'],
    ),
    Exam(
      subjectName: 'Објектно ориентирано програмирање',
      dateTime: DateTime(2025, 1, 30, 13, 0),
      rooms: ['ТМФ 138'],
    ),
    Exam(
      subjectName: 'Веб програмирање',
      dateTime: DateTime(2025, 2, 20, 9, 0),
      rooms: ['200аб'],
    ),
    Exam(
      subjectName: 'Софтверско инженерство',
      dateTime: DateTime(2026, 2, 25, 12, 0),
      rooms: ['200б'],
    ),
    Exam(
      subjectName: 'Архитектура и организација на компјутери',
      dateTime: DateTime(2025, 1, 25, 9, 0),
      rooms: ['ТМФ 138'],
    ),
    Exam(
      subjectName: 'Вештачка интелигенција',
      dateTime: DateTime(2025, 2, 28, 14, 0),
      rooms: ['215'],
    ),
  ]..sort((a, b) => a.dateTime.compareTo(b.dateTime));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 255014'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExamDetailScreen(exam: exam),
                ),
              );
            },
            child: ExamCard(exam: exam),
          );
        },
      ),
      bottomNavigationBar: BottomAppBar(
        height: 50,
        child: Center(
          child: Text(
            'Вкупно испити: ${exams.length}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
