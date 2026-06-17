class TaskEnity {
  final String id;
  final String creatorId;
  final String title;
  final String description;
  final DateTime postedAt;
  final DateTime date;
  final String color;

  TaskEnity({
    required this.id,
    required this.creatorId,
    required this.title,
    required this.description,
    required this.postedAt,
    required this.date,
    required this.color,
  });
}
