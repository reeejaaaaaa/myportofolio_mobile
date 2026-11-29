import 'package:json_annotation/json_annotation.dart';

part 'education.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Education {
  const Education({
    this.id,
    required this.institution,
    required this.level,
    required this.entryYear,
    required this.graduationYear,
    this.gpa,
    this.utbkScore,
    this.logoPath = '',
    required this.experienceAnchor,
    this.order = 0,
    this.isCurrent = false,
  });

  @JsonKey(includeToJson: false)
  final String? id;

  final String institution;
  final String level;
  final int entryYear;
  final int graduationYear;

  final String? gpa;
  final int? utbkScore;

  @JsonKey(defaultValue: '')
  final String logoPath;

  final String experienceAnchor;

  @JsonKey(defaultValue: 0)
  final int order;

  @JsonKey(defaultValue: false)
  final bool isCurrent;

  factory Education.fromJson(Map<String, dynamic> json) =>
      _$EducationFromJson(json);

  Map<String, dynamic> toJson() => _$EducationToJson(this);
}
