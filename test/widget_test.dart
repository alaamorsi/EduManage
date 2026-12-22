import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mr_mm/model/note_model.dart';
import 'package:mr_mm/model/schedule_model.dart';
import 'package:mr_mm/model/student_model.dart';
import 'package:mr_mm/modules/files/file_row.dart';
import 'package:mr_mm/modules/home/home_tiles.dart';
import 'package:mr_mm/modules/home/schedule_panel.dart';
import 'package:mr_mm/modules/notes/note_card.dart';
import 'package:mr_mm/modules/schedule/lesson_row.dart';
import 'package:mr_mm/modules/schedule/lesson_time.dart';
import 'package:mr_mm/modules/schedule/schedule_fields.dart';
import 'package:mr_mm/modules/students/exam_fields.dart';
import 'package:mr_mm/modules/students/exam_row.dart';
import 'package:mr_mm/modules/students/student_row.dart';
import 'package:mr_mm/shared/app_theme.dart';
import 'package:mr_mm/shared/components.dart';

const _long = 'Student With A Very Long Name That Has To Wrap On Small Phones';

TextStyle _plainFont({
  double? fontSize,
  FontWeight? fontWeight,
  double? height,
  double? letterSpacing,
  Color? color,
}) =>
    TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
        letterSpacing: letterSpacing,
        color: color);

ScheduleModel _lesson(String subject, String month, String day, int hour,
        int minute, String type) =>
    ScheduleModel(
        subject: subject,
        month: month,
        day: day,
        hour: hour,
        minute: minute,
        type: type);

Future<void> _pump(WidgetTester tester, Widget child,
    {bool dark = false, double scale = 1}) async {
  tester.view.physicalSize = const Size(360, 740);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    theme: AppTheme.build(dark ? AppColors.dark : AppColors.light,
        dark ? Brightness.dark : Brightness.light,
        font: _plainFont),
    builder: (context, app) => MediaQuery(
      data:
          MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
      child: app!,
    ),
    home: Scaffold(
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(20), child: child),
    ),
  ));
}

void main() {
  final now = DateTime(2026, 12, 22, 10);

  test('initials come from the first and last name', () {
    expect(initialsOf('Student A'), 'SA');
    expect(initialsOf('  one   two three '), 'OT');
    expect(initialsOf('Solo'), 'S');
    expect(initialsOf(''), '?');
  });

  test('lessons use the date closest to today and sort by time', () {
    final lessons = [
      _lesson('January', '1', '5', 9, 0, 'am'),
      _lesson('Noon', '12', '23', 12, 5, 'pm'),
      _lesson('Morning', '12', '23', 9, 0, 'am'),
      _lesson('Midnight', '12', '23', 12, 0, 'am'),
      _lesson('This morning', '12', '22', 8, 0, 'am'),
      _lesson('Past', '12', '1', 8, 0, 'am'),
    ];
    final next = LessonTime.upcoming(lessons, now);
    expect(next.map((l) => l.lesson.subject),
        ['Midnight', 'Morning', 'Noon', 'January']);
    expect(next.first.fullDate, 'Wednesday, 23 December');
    expect(next.first.relativeDay, 'Tomorrow');
    expect(next[2].clock, '12:05');
    expect(next.last.fullDate, 'Tuesday, 5 January');

    final days = LessonDay.group(lessons, now);
    expect(days.first.first.relativeDay, 'Today');
    expect(days.last.isPast, isTrue);
  });

  test('a day that does not exist keeps its text and gets no weekday', () {
    final lesson = LessonTime(_lesson('A', '2', '31', 9, 0, 'am'), now: now);
    expect(lesson.fullDate, '31 February');
    expect(lesson.isUpcoming, isFalse);
  });

  test('whole grades drop the decimal', () {
    expect(formatGrade(42), '42');
    expect(formatGrade(42.5), '42.5');
  });

  for (final dark in [false, true]) {
    testWidgets('rows fit 360 px with large text, dark: $dark', (tester) async {
      final semantics = tester.ensureSemantics();
      final taps = <String>[];
      final lessons = [
        _lesson(_long, '12', '23', 12, 45, 'pm'),
        _lesson('Algebra', '12', '24', 9, 0, 'am'),
      ];
      final student = StudentModel(name: _long, stage: 'Secondary stage');
      await _pump(
        tester,
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SchedulePanel(
                upcoming: LessonTime.upcoming(lessons, now),
                onTap: () => taps.add('panel')),
            StudentsTile(
                students: List.filled(12, student),
                onTap: () => taps.add('students')),
            StudentRow(student: student, onTap: () => taps.add('student')),
            ExamRow(
                item: StudentDetailsModel(
                    exam: 'Exam $_long', degree: 8, maxDegree: 100),
                onTap: () => taps.add('exam')),
            NoteCard(
                note: NoteModel(title: 'Note', body: _long, time: 'May 1'),
                onTap: () => taps.add('note')),
            FileRow(
                name: '$_long.pdf',
                isPdf: true,
                url: '',
                onTap: () => taps.add('file')),
            for (final day in LessonDay.group(lessons, now))
              LessonDayCard(
                  day: day, onTap: (l) => taps.add('lesson ${l.lesson.day}')),
          ],
        ),
        dark: dark,
        scale: 1.3,
      );
      expect(tester.takeException(), isNull);
      expect(find.text('12 students'), findsOneWidget);
      expect(find.text('Below half'), findsOneWidget);
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));

      for (final type in [
        SchedulePanel,
        StudentsTile,
        StudentRow,
        ExamRow,
        NoteCard,
        FileRow,
        LessonRow,
      ]) {
        await tester.ensureVisible(find.byType(type).first);
        await tester.pump();
        await tester.tap(find.byType(type).first);
      }
      await tester.pump(const Duration(seconds: 1));
      expect(taps, [
        'panel',
        'students',
        'student',
        'exam',
        'note',
        'file',
        'lesson 23',
      ]);
      semantics.dispose();
    });
  }

  testWidgets('exam form keeps its validation messages', (tester) async {
    final key = GlobalKey<FormState>();
    final exam = TextEditingController();
    final degree = TextEditingController();
    final max = TextEditingController();
    await _pump(
        tester,
        Form(
            key: key,
            child: ExamFields(exam: exam, degree: degree, maxDegree: max)),
        scale: 1.3);
    expect(key.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Exam can\'t be empty'), findsOneWidget);
    expect(find.text('Student degree can\'t be empty'), findsOneWidget);
    expect(find.text('Max degree can\'t be empty'), findsOneWidget);

    exam.text = 'Quiz';
    degree.text = '30';
    max.text = '20';
    key.currentState!.validate();
    await tester.pump();
    expect(
        find.text('Degree can\'t be greater than max degree'), findsOneWidget);
    degree.text = '20';
    expect(key.currentState!.validate(), isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('schedule form shows month names but keeps stored numbers',
      (tester) async {
    final key = GlobalKey<FormState>();
    final fields = List.generate(6, (_) => TextEditingController());
    await _pump(
        tester,
        Form(
          key: key,
          child: ScheduleFields(
              subject: fields[0],
              month: fields[1],
              day: fields[2],
              hour: fields[3],
              minute: fields[4],
              type: fields[5]),
        ));
    expect(fields[1].text, '1');
    await tester.tap(find.text('January'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('March').last);
    await tester.pumpAndSettle();
    expect(fields[1].text, '3');
    expect(fields[5].text, 'am');

    fields[4].text = '75';
    expect(key.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Subject can\'t be empty!'), findsOneWidget);
    expect(find.text('Invalid, must between 0-59'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('primary button ignores taps while loading', (tester) async {
    var taps = 0;
    Widget button(bool loading) =>
        PrimaryButton(label: 'Save', loading: loading, onPressed: () => taps++);
    await _pump(tester, button(false));
    await tester.tap(find.text('Save'));
    expect(taps, 1);
    await _pump(tester, button(true));
    await tester.tap(find.byType(PrimaryButton), warnIfMissed: false);
    expect(taps, 1);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
