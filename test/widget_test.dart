import 'package:flutter_test/flutter_test.dart';
import 'package:abvmu_mbbs_pyq/data/subject_data.dart';
import 'package:abvmu_mbbs_pyq/models/subject_model.dart';

void main() {
  test('Contains exact 4 academic years and 14 MBBS subjects', () {
    expect(SubjectData.academicYears.length, 4);
    expect(SubjectData.subjects.length, 14);
    expect(SubjectData.subjectCountForYear(AcademicYearId.firstYear), 3);
    expect(SubjectData.subjectCountForYear(AcademicYearId.secondYear), 3);
    expect(SubjectData.subjectCountForYear(AcademicYearId.thirdYear), 4);
    expect(SubjectData.subjectCountForYear(AcademicYearId.finalYear), 4);
  });
}
