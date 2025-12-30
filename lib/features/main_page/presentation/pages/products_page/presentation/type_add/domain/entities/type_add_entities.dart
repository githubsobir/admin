import 'package:freezed_annotation/freezed_annotation.dart';
part 'type_add_entities.freezed.dart';

@freezed
abstract class TypeAddEntities with _$TypeAddEntities {

  factory TypeAddEntities({
    required String id,
    required String image,
    required bool isActive,
    required String name,
    required String sortOrder
}) = _TypeAddEntities;

}