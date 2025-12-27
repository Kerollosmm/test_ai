import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:csms_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:csms_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:csms_app/features/auth/domain/entities/user_entity.dart';

import 'login_usecase_test.mocks.dart';

@GenerateMocks([AuthRepository])
void main() {
  late LoginUseCase usecase;
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    usecase = LoginUseCase(mockAuthRepository);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password';
  const tUser = UserEntity(uid: '1', email: tEmail, role: 'servant');

  test('should get user entity from the repository when login is successful', () async {
    // arrange
    when(mockAuthRepository.login(any, any))
        .thenAnswer((_) async => const Right(tUser));

    // act
    final result = await usecase(LoginParams(email: tEmail, password: tPassword));

    // assert
    expect(result, const Right(tUser));
    verify(mockAuthRepository.login(tEmail, tPassword));
    verifyNoMoreInteractions(mockAuthRepository);
  });
}
