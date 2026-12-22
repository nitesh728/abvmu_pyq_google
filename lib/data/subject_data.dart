import 'package:flutter/material.dart';
import '../models/subject_model.dart';

class SubjectData {
  SubjectData._();

  static const List<AcademicYearModel> academicYears = [
    AcademicYearModel(
      id: AcademicYearId.firstYear,
      title: 'First Year MBBS',
      shortTitle: 'First Year\nMBBS',
      folderName: 'first_year',
      icon: Icons.air_rounded,
      accent: SubjectAccent.blue,
      useGridForSubjects: false,
    ),
    AcademicYearModel(
      id: AcademicYearId.secondYear,
      title: 'Second Year MBBS',
      shortTitle: 'Second Year\nMBBS',
      folderName: 'second_year',
      icon: Icons.medical_services_outlined,
      accent: SubjectAccent.purple,
      useGridForSubjects: false,
    ),
    AcademicYearModel(
      id: AcademicYearId.thirdYear,
      title: 'Third Year MBBS',
      shortTitle: 'Third Year\nMBBS',
      folderName: 'third_year',
      icon: Icons.vaccines_rounded,
      accent: SubjectAccent.teal,
      useGridForSubjects: true,
    ),
    AcademicYearModel(
      id: AcademicYearId.finalYear,
      title: 'Final Year MBBS',
      shortTitle: 'Final Year\nMBBS',
      folderName: 'final_year',
      icon: Icons.menu_book_rounded,
      accent: SubjectAccent.magenta,
      useGridForSubjects: true,
    ),
  ];

  /// Exact 14 MBBS subjects organized by academic year.
  static const List<SubjectModel> subjects = [
    // FIRST YEAR MBBS (3 Subjects)
    SubjectModel(
      id: 'anatomy',
      yearId: AcademicYearId.firstYear,
      name: 'Anatomy',
      shortName: 'Anatomy',
      icon: Icons.accessibility_new_rounded,
      accent: SubjectAccent.blue,
    ),
    SubjectModel(
      id: 'physiology',
      yearId: AcademicYearId.firstYear,
      name: 'Physiology',
      shortName: 'Physiology',
      icon: Icons.monitor_heart_rounded,
      accent: SubjectAccent.purple,
    ),
    SubjectModel(
      id: 'biochemistry',
      yearId: AcademicYearId.firstYear,
      name: 'Biochemistry',
      shortName: 'Biochemistry',
      icon: Icons.science_rounded,
      accent: SubjectAccent.teal,
    ),

    // SECOND YEAR MBBS (3 Subjects)
    SubjectModel(
      id: 'pathology',
      yearId: AcademicYearId.secondYear,
      name: 'Pathology',
      shortName: 'Pathology',
      icon: Icons.biotech_rounded,
      accent: SubjectAccent.purple,
    ),
    SubjectModel(
      id: 'pharmacology',
      yearId: AcademicYearId.secondYear,
      name: 'Pharmacology',
      shortName: 'Pharmacology',
      icon: Icons.medication_rounded,
      accent: SubjectAccent.blue,
    ),
    SubjectModel(
      id: 'microbiology',
      yearId: AcademicYearId.secondYear,
      name: 'Microbiology',
      shortName: 'Microbiology',
      icon: Icons.coronavirus_outlined,
      accent: SubjectAccent.teal,
    ),

    // THIRD YEAR MBBS (4 Subjects)
    SubjectModel(
      id: 'community_medicine',
      yearId: AcademicYearId.thirdYear,
      name: 'Community Medicine (PSM)',
      shortName: 'Community Medicine (PSM)',
      icon: Icons.groups_rounded,
      accent: SubjectAccent.teal,
    ),
    SubjectModel(
      id: 'forensic_medicine',
      yearId: AcademicYearId.thirdYear,
      name: 'Forensic Medicine and Toxicology (FMT)',
      shortName: 'Forensic Medicine (FMT)',
      icon: Icons.balance_rounded,
      accent: SubjectAccent.purple,
    ),
    SubjectModel(
      id: 'ophthalmology',
      yearId: AcademicYearId.thirdYear,
      name: 'Ophthalmology',
      shortName: 'Ophthalmology',
      icon: Icons.visibility_rounded,
      accent: SubjectAccent.blue,
    ),
    SubjectModel(
      id: 'ent',
      yearId: AcademicYearId.thirdYear,
      name: 'ENT',
      shortName: 'ENT',
      icon: Icons.hearing_rounded,
      accent: SubjectAccent.magenta,
    ),

    // FINAL YEAR MBBS (4 Subjects)
    SubjectModel(
      id: 'general_medicine',
      yearId: AcademicYearId.finalYear,
      name: 'General Medicine',
      shortName: 'General Medicine',
      icon: Icons.medical_information_rounded,
      accent: SubjectAccent.blue,
    ),
    SubjectModel(
      id: 'general_surgery',
      yearId: AcademicYearId.finalYear,
      name: 'General Surgery',
      shortName: 'General Surgery',
      icon: Icons.healing_rounded,
      accent: SubjectAccent.purple,
    ),
    SubjectModel(
      id: 'obstetrics_gynaecology',
      yearId: AcademicYearId.finalYear,
      name: 'Obstetrics and Gynaecology',
      shortName: 'Obstetrics & Gynaecology',
      icon: Icons.pregnant_woman_rounded,
      accent: SubjectAccent.teal,
    ),
    SubjectModel(
      id: 'paediatrics',
      yearId: AcademicYearId.finalYear,
      name: 'Paediatrics',
      shortName: 'Paediatrics',
      icon: Icons.child_care_rounded,
      accent: SubjectAccent.magenta,
    ),
  ];

  static List<SubjectModel> getSubjectsForYear(AcademicYearId yearId) {
    return subjects.where((s) => s.yearId == yearId).toList(growable: false);
  }

  static AcademicYearModel getYearById(AcademicYearId yearId) {
    return academicYears.firstWhere((y) => y.id == yearId);
  }

  static int subjectCountForYear(AcademicYearId yearId) {
    return getSubjectsForYear(yearId).length;
  }
}
