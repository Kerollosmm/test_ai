import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, UserEntity>> login(String email, String password) async {
    try {
      final userModel = await remoteDataSource.login(email, password);
      return Right(userModel);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // NOTE: register was not in the interface in the provided file, so I will remove the @override and just keep it as a method or remove it if not needed by domain yet.
  // But wait, the previous implementation had it. The domain file I just read shows it's NOT there.
  // I will add it to the domain interface because registration is key for Phase 1.

  Future<Either<Failure, UserEntity>> register(String email, String password, String role) async {
     try {
      final userModel = await remoteDataSource.register(email, password, role);
      return Right(userModel);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      return const Right(null);
    } catch (e) {
       return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async {
     try {
      final userModel = await remoteDataSource.getCurrentUser();
      if (userModel != null) {
        return Right(userModel);
      } else {
        return const Left(CacheFailure('No user logged in')); // Using CacheFailure for local state miss
      }
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
