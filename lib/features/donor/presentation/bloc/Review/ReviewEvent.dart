abstract class ReviewEvent {}

class ReviewSubmitted extends ReviewEvent {
  final String donorId;
  final String reviewerId;
  final String rating;
  final String reviewTitle;
  final String reviewContent;
  final String reviewDateTime;

  ReviewSubmitted({
    required this.donorId,
    required this.reviewerId,
    required this.rating,
    required this.reviewTitle,
    required this.reviewContent,
    required this.reviewDateTime,
  });
}
