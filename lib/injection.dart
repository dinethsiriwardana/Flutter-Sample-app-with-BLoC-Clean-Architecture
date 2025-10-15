import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'core/network/dio_client.dart';

// Core
import 'core/network_info.dart';

// Data - Auth
import 'data/auth/datasources/auth_local_data_source.dart';
import 'data/auth/datasources/auth_remote_data_source.dart';
import 'data/auth/repositories/auth_repository_impl.dart';

// Data - Sample
import 'data/sample/datasources/sample_local_data_source.dart';
import 'data/sample/datasources/sample_remote_data_source.dart';
import 'data/sample/repositories/sample_repository_impl.dart';

// Domain - Auth
import 'domain/auth/repositories/auth_repository.dart';
import 'domain/auth/usecases/login_usecase.dart';
import 'domain/auth/usecases/register_usecase.dart';
import 'domain/auth/usecases/is_logged_in_usecase.dart';
import 'domain/auth/usecases/sign_in_with_email_and_password_usecase.dart';
import 'domain/auth/usecases/sign_up_with_email_and_password_usecase.dart';
import 'domain/auth/usecases/sign_in_with_google_usecase.dart';
import 'domain/auth/usecases/sign_in_with_apple_usecase.dart';
import 'domain/auth/usecases/sign_out_usecase.dart';
import 'domain/auth/usecases/get_current_user_usecase.dart';
import 'domain/auth/usecases/send_password_reset_email_usecase.dart';

// Domain - Sample
import 'domain/sample/repositories/sample_repository.dart';
import 'domain/sample/usecases/sample_create_usecase.dart';
import 'domain/sample/usecases/sample_get_list_usecase.dart';
import 'domain/sample/usecases/sample_get_by_id_usecase.dart';
import 'domain/sample/usecases/sample_update_usecase.dart';
import 'domain/sample/usecases/sample_delete_usecase.dart';

// Presentation - Auth
import 'presentation/auth/bloc/login_bloc/login_bloc.dart';
import 'presentation/auth/bloc/register_bloc/register_bloc.dart';
import 'presentation/auth/bloc/auth_bloc/auth_status_bloc.dart';
import 'presentation/auth/bloc/auth_bloc/auth_bloc.dart';
import 'presentation/home/bloc/home_bloc.dart';

// Presentation - Sample
import 'presentation/sample/bloc/sample_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Sample
  /// BLoC registration for Sample feature
  ///
  /// SampleBloc coordinates all sample-related operations (CRUD)
  /// Registered as factory to create new instances when needed
  /// Dependencies: All sample use cases injected automatically by GetIt
  sl.registerFactory(
    () => SampleBloc(
      createUseCase: sl<SampleCreateUseCase>(),
      getListUseCase: sl<SampleGetListUseCase>(),
      getByIdUseCase: sl<SampleGetByIdUseCase>(),
      updateUseCase: sl<SampleUpdateUseCase>(),
      deleteUseCase: sl<SampleDeleteUseCase>(),
    ),
  );

  /// Use Cases registration for Sample feature
  ///
  /// Each use case handles specific business logic operation
  /// Registered as lazy singletons for efficient memory usage
  /// Dependencies: SampleRepository injected automatically
  sl.registerLazySingleton(() => SampleCreateUseCase(sl<SampleRepository>()));
  sl.registerLazySingleton(() => SampleGetListUseCase(sl<SampleRepository>()));
  sl.registerLazySingleton(() => SampleGetByIdUseCase(sl<SampleRepository>()));
  sl.registerLazySingleton(() => SampleUpdateUseCase(sl<SampleRepository>()));
  sl.registerLazySingleton(() => SampleDeleteUseCase(sl<SampleRepository>()));

  /// Repository registration for Sample feature
  ///
  /// SampleRepositoryImpl implements the domain layer contract
  /// Coordinates between remote and local data sources
  /// Dependencies: Data sources and NetworkInfo injected automatically
  sl.registerLazySingleton<SampleRepository>(
    () => SampleRepositoryImpl(
      remoteDataSource: sl<SampleRemoteDataSource>(),
      localDataSource: sl<SampleLocalDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  /// Data Sources registration for Sample feature
  ///
  /// Remote data source handles API communication
  /// Local data source handles caching with SharedPreferences
  /// Both registered as lazy singletons for efficient resource usage
  sl.registerLazySingleton<SampleRemoteDataSource>(
    () => SampleRemoteDataSourceImpl(dioClient: sl<DioClient>()),
  );

  sl.registerLazySingleton<SampleLocalDataSource>(
    () => SampleLocalDataSourceImpl(sharedPreferences: sl<SharedPreferences>()),
  );

  //! Features - Home
  // Bloc
  sl.registerFactory(() => HomeBloc());

  //! Features - Auth
  // Bloc
  sl.registerFactory(
    () => LoginBloc(
      loginUseCase: sl(),
      signInWithGoogleUseCase: sl(),
      signInWithAppleUseCase: sl(),
      authRepository: sl(),
    ),
  );
  sl.registerFactory(() => RegisterBloc(registerUseCase: sl()));
  sl.registerFactory(() => AuthStatusBloc(isLoggedInUseCase: sl()));

  // Firebase Auth Bloc
  sl.registerFactory(
    () => AuthBloc(
      signInWithEmailAndPasswordUseCase: sl(),
      signUpWithEmailAndPasswordUseCase: sl(),
      signInWithGoogleUseCase: sl(),
      signInWithAppleUseCase: sl(),
      signOutUseCase: sl(),
      getCurrentUserUseCase: sl(),
      sendPasswordResetEmailUseCase: sl(),
      authRepository: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => IsLoggedInUseCase(sl()));

  // Firebase Auth Use cases
  sl.registerLazySingleton(() => SignInWithEmailAndPasswordUseCase(sl()));
  sl.registerLazySingleton(() => SignUpWithEmailAndPasswordUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithGoogleUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithAppleUseCase(sl()));
  sl.registerLazySingleton(() => SignOutUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));
  sl.registerLazySingleton(() => SendPasswordResetEmailUseCase(sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(firebaseAuth: sl(), googleSignIn: sl()),
  );

  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sharedPreferences: sl()),
  );

  //! Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => DioClient());
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => GoogleSignIn());
}
