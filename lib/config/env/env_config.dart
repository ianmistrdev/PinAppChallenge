import 'package:envied/envied.dart';

part 'env_config.g.dart';

@Envied(path: 'lib/config/env/.env_config')
abstract class EnvConfig {
  @EnviedField(varName: 'BASE_URL')
  static final String baseURL = _EnvConfig.baseURL;
}
