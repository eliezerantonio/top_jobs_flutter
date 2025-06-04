import 'package:top_jobs_flutter/features/auth/data/models/models.dart';
import 'package:top_jobs_flutter/features/auth/domain/entities/entities.dart';

class UserMapper {
  static UserEntity userModelToEntity(UserModel userModel) {
    return UserEntity(
      id: userModel.id,
      name: userModel.name,
      email: userModel.email,
      phone: userModel.phone,
    );
  }
}
