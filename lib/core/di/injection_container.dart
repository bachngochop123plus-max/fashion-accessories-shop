import 'package:get_it/get_it.dart';
import '../data/catalog_repository.dart';
import '../data/database_helper.dart';
import '../services/api_service.dart';
import '../services/device_service.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/cart/presentation/cubit/cart_cubit.dart';

final GetIt sl = GetIt.instance;

Future<void> init() async {
  // Services
  final deviceService = DeviceService();
  await deviceService.init();
  sl.registerSingleton<DeviceService>(deviceService);

  sl.registerLazySingleton<ApiService>(() => ApiService());

  // Data sources
  sl.registerSingleton<DatabaseHelper>(DatabaseHelper.instance);
  sl.registerSingleton<CatalogRepository>(CatalogRepository.instance);

  // Cubits / BLoCs
  sl.registerFactory<AuthCubit>(
    () => AuthCubit(
      deviceService: sl<DeviceService>(),
      databaseHelper: sl<DatabaseHelper>(),
    ),
  );

  sl.registerFactory<CartCubit>(
    () => CartCubit(databaseHelper: sl<DatabaseHelper>()),
  );
}
