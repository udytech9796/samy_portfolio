import 'package:get_it/get_it.dart';
import '../theme/theme_cubit.dart';
import '../../features/about/data/repo/about_repo.dart';
import '../../features/about/logic/about_cubit.dart';
import '../../features/experience/data/repo/experience_repo.dart';
import '../../features/experience/logic/experience_cubit.dart';
import '../../features/home_screen/logic/home_cubit.dart';
import '../../features/projects/data/repo/projects_repo.dart';
import '../../features/projects/logic/projects_cubit.dart';
import '../../features/sidebar/data/repo/sidebar_repo.dart';
import '../../features/sidebar/logic/sidebar_cubit.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // Repos
  getIt
    ..registerLazySingleton(SidebarRepo.new)
    ..registerLazySingleton(AboutRepo.new)
    ..registerLazySingleton(ExperienceRepo.new)
    ..registerLazySingleton(ProjectsRepo.new);

  // Cubits
  getIt
    ..registerLazySingleton(ThemeCubit.new)
    ..registerLazySingleton(HomeCubit.new)
    ..registerFactory(() => SidebarCubit(getIt()))
    ..registerFactory(() => AboutCubit(getIt()))
    ..registerFactory(() => ExperienceCubit(getIt()))
    ..registerFactory(() => ProjectsCubit(getIt()));
}
