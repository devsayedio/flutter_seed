import 'package:flutter_seed/core/base/base_presenter.dart';
import 'package:flutter_seed/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:flutter_seed/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:flutter_seed/features/onboarding/presentation/presenter/onboarding_presenter.dart';

import 'package:get_it/get_it.dart';

class OnboardingDi {
  static Future<void> setup(GetIt serviceLocator) async {
    //  Data Source

    //  Repository
    serviceLocator.registerLazySingleton<OnboardingRepository>(
      () => OnboardingRepositoryImpl(),
    );

    // Use Cases

    // Presenters
    serviceLocator.registerFactory(() => loadPresenter(OnboardingPresenter()));
  }
}
