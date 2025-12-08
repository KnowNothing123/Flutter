class StudyLevel {
  final int id;
  final String label;

  const StudyLevel({required this.id, required this.label});
}

// 🔹 List of levels (14 total)
const studyLevels = [
  StudyLevel(id: 1, label: "Starter (0 - 2.0)"),
  StudyLevel(id: 2, label: "Mover (2.0 - 2.5)"),
  StudyLevel(id: 3, label: "Flyer (2.5 - 3.0)"),
  StudyLevel(id: 4, label: "KET (3.0 - 3.5)"),
  StudyLevel(id: 5, label: "PET (4.0 - 5.0)"),
  StudyLevel(id: 6, label: "Pre B1 (3.5 - 4.0)"),
  StudyLevel(id: 7, label: "Intermediate B1 (4.0 - 4.5)"),
  StudyLevel(id: 8, label: "Advanced B1 (4.5 - 5.0)"),
  StudyLevel(id: 9, label: "Pre B2 (5.0 - 5.5)"),
  StudyLevel(id: 10, label: "Intermediate B2 (5.5 - 6.0)"),
  StudyLevel(id: 11, label: "Advanced B2 (6.0 - 6.5)"),
  StudyLevel(id: 12, label: "Pre C1 (6.5 - 7.0)"),
  StudyLevel(id: 13, label: "Intermediate C1 (7.0 - 7.5)"),
  StudyLevel(id: 14, label: "Advanced C 1 (7.5 - 8.0+)"),
];
