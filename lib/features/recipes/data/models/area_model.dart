import 'package:equatable/equatable.dart';

class AreaModel extends Equatable {
  final String strArea;

  const AreaModel({
    required this.strArea,
  });

  factory AreaModel.fromJson(Map<String, dynamic> json) {
    return AreaModel(
      strArea: json['strArea'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'strArea': strArea,
    };
  }

  @override
  List<Object?> get props => [strArea];
}
