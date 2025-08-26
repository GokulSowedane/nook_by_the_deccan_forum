// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

class PollDataModel {
  DateTime createdAt;
  String question;
  List<String>? votersList;
  List<Option> options;
  PollDataModel({
    required this.createdAt,
    required this.question,
    this.votersList,
    required this.options,
  });

  PollDataModel copyWith({
    DateTime? createdAt,
    String? question,
    List<String>? votersList,
    List<Option>? options,
  }) {
    return PollDataModel(
      createdAt: createdAt ?? this.createdAt,
      question: question ?? this.question,
      votersList: votersList ?? this.votersList,
      options: options ?? this.options,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt.millisecondsSinceEpoch,
      'question': question,
      'votersList': votersList,
      'options': options.map((x) => x.toJson()).toList(),
    };
  }

  factory PollDataModel.fromMap(Map<String, dynamic> map) {
    return PollDataModel(
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      question: map['question'] as String,
      votersList:
          map['votersList'] != null
              ? List<String>.from((map['votersList'] as List<dynamic>))
              : null,
      options: List<Option>.from(
        (map['options'] as List<dynamic>).map<Option>(
          (x) => Option.fromJson(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory PollDataModel.fromJson(String source) =>
      PollDataModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PollDataModel(createdAt: $createdAt, question: $question, votersList: $votersList, options: $options)';
  }

  @override
  bool operator ==(covariant PollDataModel other) {
    if (identical(this, other)) return true;

    return other.createdAt == createdAt &&
        other.question == question &&
        listEquals(other.votersList, votersList) &&
        listEquals(other.options, options);
  }

  @override
  int get hashCode {
    return createdAt.hashCode ^
        question.hashCode ^
        votersList.hashCode ^
        options.hashCode;
  }
}

class Option {
  String text;
  int votes;

  Option({required this.text, required this.votes});

  factory Option.fromJson(Map<String, dynamic> json) =>
      Option(text: json["text"], votes: json["votes"]);

  Map<String, dynamic> toJson() => {"text": text, "votes": votes};
}
