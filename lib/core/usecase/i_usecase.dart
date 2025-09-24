import 'package:blog_app/core/errors/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class IUseCase<SuccessType, Params> {
  // Either: definida en el paquete (fpdart)
  // Failure: para cuando el método genere un error
  // SuccessType: para cuando no haya errores.
  // Params: para pasar parámetros variables y sea un método genérico.
  // RESUMEN: Permite ejecutar métodos que tengan diferente número de
  // parámetros.

  // call: método para llamar a un Use Case con parámetros variables
  Future<Either<Failure, SuccessType>> call(Params params);
}