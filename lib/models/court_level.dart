class CourtLevel {
  final int id;
  final String label;

  const CourtLevel({required this.id, required this.label});
}

// 🔹 List of levels (14 total)
const courtLevels = [
  CourtLevel(id: 1, label: "Junior (IELTS 5.0)"),
  CourtLevel(id: 2, label: "Senior (IELTS 5.0-8.0+)"),
];
