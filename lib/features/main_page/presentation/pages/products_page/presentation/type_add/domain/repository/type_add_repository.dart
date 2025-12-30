import 'package:admin/core/errors/fails.dart';
import 'package:admin/features/main_page/presentation/pages/products_page/presentation/type_add/domain/entities/type_add_entities.dart';
import 'package:dartz/dartz.dart';

abstract class TypeAddRepository {
  Future<Either<Failure, List<TypeAddEntities>>> getData();
  Future<Either<Failure, List<TypeAddEntities>>> addData(TypeAddEntities data);
}
