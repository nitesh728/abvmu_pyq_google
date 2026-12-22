import 'package:flutter/material.dart';

enum AcademicYearId {
  firstYear,
  secondYear,
  thirdYear,
  finalYear,
}

enum SubjectAccent {
  blue,
  purple,
  teal,
  magenta,
}

class SubjectModel {
  const SubjectModel({
    required this.id,
    required this.yearId,
    required this.name,
    required this.shortName,
    required this.icon,
    required this.accent,
  });

  final String id;
  final AcademicYearId yearId;
  final String name;
  final String shortName;
  final IconData icon;
  final SubjectAccent accent;
}

class AcademicYearModel {
  const AcademicYearModel({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.folderName,
    required this.icon,
    required this.accent,
    required this.useGridForSubjects,
  });

  final AcademicYearId id;
  final String title;
  final String shortTitle;
  final String folderName;
  final IconData icon;
  final SubjectAccent accent;
  final bool useGridForSubjects;
}
