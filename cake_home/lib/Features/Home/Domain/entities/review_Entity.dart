class ReviewEntity {
  final int id;
  final String userName;
  final int rating;
  final String comment;
  final String createdAt;
  final int product;

  const ReviewEntity({
    required this.id,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.createdAt,
    required this.product,
  });
}
