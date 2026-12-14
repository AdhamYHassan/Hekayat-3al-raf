import 'package:hekayat_3al_raf/features/moments/data/datasources/i_moments_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/moments/data/datasources/moments_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/moments/data/repositories/moments_repository_impl.dart';
import 'package:hekayat_3al_raf/features/moments/domain/repositories/i_moments_repository.dart';
import 'package:hekayat_3al_raf/features/moments/domain/usecases/get_moment_details_usecase.dart';
import 'package:hekayat_3al_raf/features/moments/domain/usecases/get_moments_list_usecase.dart';
import 'package:hekayat_3al_raf/features/moments/presentation/bloc/moment_details_cubit.dart';
import 'package:hekayat_3al_raf/features/moments/presentation/bloc/moments_list_cubit.dart';
import 'package:hekayat_3al_raf/features/news/data/datasources/i_news_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/news/data/datasources/news_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/news/data/repositories/news_repository_impl.dart';
import 'package:hekayat_3al_raf/features/news/domain/repositories/i_news_repository.dart';
import 'package:hekayat_3al_raf/features/news/domain/usecases/get_news_details_usecase.dart';
import 'package:hekayat_3al_raf/features/news/domain/usecases/get_news_list_usecase.dart';
import 'package:hekayat_3al_raf/features/news/presentation/bloc/news_details_cubit.dart';
import 'package:hekayat_3al_raf/features/news/presentation/bloc/news_list_cubit.dart';
import 'package:hekayat_3al_raf/features/regions/data/datasources/i_regions_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/regions/data/datasources/regions_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/regions/data/repositories/regions_repository_impl.dart';
import 'package:hekayat_3al_raf/features/regions/domain/repositories/i_regions_repository.dart';
import 'package:hekayat_3al_raf/features/regions/domain/usecases/get_region_details_usecase.dart';
import 'package:hekayat_3al_raf/features/regions/presentation/bloc/region_details_cubit.dart';
import 'package:hekayat_3al_raf/features/podcast/data/datasources/i_podcast_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/podcast/data/datasources/podcast_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/podcast/data/repositories/podcast_repository_impl.dart';
import 'package:hekayat_3al_raf/features/podcast/domain/repositories/i_podcast_repository.dart';
import 'package:hekayat_3al_raf/features/podcast/domain/usecases/get_podcast_details_usecase.dart';
import 'package:hekayat_3al_raf/features/podcast/domain/usecases/get_podcasts_list_usecase.dart';
import 'package:hekayat_3al_raf/features/podcast/presentation/bloc/podcast_details_cubit.dart';
import 'package:hekayat_3al_raf/features/podcast/presentation/bloc/podcasts_list_cubit.dart';
import 'package:hekayat_3al_raf/features/splash/data/datasources/splash_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/splash/data/repositories/splash_repository_impl.dart';
import 'package:hekayat_3al_raf/features/splash/domain/repositories/i_splash_repository.dart';
import 'package:hekayat_3al_raf/features/splash/domain/usecases/get_app_config_usecase.dart';
import 'package:hekayat_3al_raf/features/profile/data/datasources/i_profile_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:hekayat_3al_raf/features/profile/domain/repositories/i_profile_repository.dart';
import 'package:hekayat_3al_raf/features/profile/domain/usecases/get_my_messages_usecase.dart';
import 'package:hekayat_3al_raf/features/profile/domain/usecases/get_my_stories_usecase.dart';
import 'package:hekayat_3al_raf/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:hekayat_3al_raf/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:hekayat_3al_raf/features/profile/domain/usecases/delete_account_usecase.dart';
import 'package:hekayat_3al_raf/features/profile/presentation/bloc/my_messages_cubit.dart';
import 'package:hekayat_3al_raf/features/profile/presentation/bloc/my_stories_cubit.dart';
import 'package:hekayat_3al_raf/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hekayat_3al_raf/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/auth/data/datasources/i_auth_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:hekayat_3al_raf/features/auth/domain/repositories/i_auth_repository.dart';
import 'package:hekayat_3al_raf/features/auth/domain/usecases/login_usecase.dart';
import 'package:hekayat_3al_raf/features/auth/domain/usecases/register_usecase.dart';
import 'package:hekayat_3al_raf/features/auth/domain/usecases/request_password_reset_usecase.dart';
import 'package:hekayat_3al_raf/features/auth/domain/usecases/confirm_password_reset_usecase.dart';
import 'package:hekayat_3al_raf/features/auth/presentation/bloc/login_cubit.dart';
import 'package:hekayat_3al_raf/features/auth/presentation/bloc/register_cubit.dart';
import 'package:hekayat_3al_raf/features/auth/presentation/bloc/reset_password_cubit.dart';
import 'package:hekayat_3al_raf/features/contact/data/datasources/contact_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/contact/data/datasources/i_contact_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/contact/data/repositories/contact_repository_impl.dart';
import 'package:hekayat_3al_raf/features/contact/domain/repositories/i_contact_repository.dart';
import 'package:hekayat_3al_raf/features/contact/domain/usecases/submit_contact_message_usecase.dart';
import 'package:hekayat_3al_raf/features/contact/presentation/bloc/contact_us_cubit.dart';
import 'package:hekayat_3al_raf/core/network/dio_factory.dart';
import 'package:hekayat_3al_raf/core/network/inetwork_helper.dart';
import 'package:hekayat_3al_raf/core/network/network_helper.dart';
import 'package:hekayat_3al_raf/core/media/audio/cubit/audio_playback_cubit.dart';
import 'package:hekayat_3al_raf/core/media/audio/service/i_audio_player_service.dart';
import 'package:hekayat_3al_raf/core/media/audio/service/i_audio_recorder_service.dart';
import 'package:hekayat_3al_raf/core/media/audio/service/just_audio_player_service.dart';
import 'package:hekayat_3al_raf/core/media/audio/service/record_audio_recorder_service.dart';
import 'package:hekayat_3al_raf/core/media/video/cubit/video_playback_cubit.dart';
import 'package:hekayat_3al_raf/core/media/video/service/default_video_player_service.dart';
import 'package:hekayat_3al_raf/features/ambassadors/data/datasources/ambassador_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/ambassadors/data/datasources/i_ambassador_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/ambassadors/data/repositories/ambassador_repository_impl.dart';
import 'package:hekayat_3al_raf/features/ambassadors/domain/repositories/i_ambassador_repository.dart';
import 'package:hekayat_3al_raf/features/ambassadors/domain/usecases/get_ambassador_details_usecase.dart';
import 'package:hekayat_3al_raf/features/ambassadors/domain/usecases/get_ambassadors_list_usecase.dart';
import 'package:hekayat_3al_raf/features/ambassadors/presentation/bloc/ambassador_details_cubit.dart';
import 'package:hekayat_3al_raf/features/ambassadors/presentation/bloc/ambassadors_list_cubit.dart';
import 'package:hekayat_3al_raf/features/submit_story/data/datasources/i_submit_story_local_data_source.dart';
import 'package:hekayat_3al_raf/features/submit_story/data/datasources/i_submit_story_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/submit_story/data/datasources/submit_story_local_data_source.dart';
import 'package:hekayat_3al_raf/features/submit_story/data/datasources/submit_story_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/submit_story/data/repositories/submit_story_repository_impl.dart';
import 'package:hekayat_3al_raf/features/submit_story/domain/repositories/i_submit_story_repository.dart';
import 'package:hekayat_3al_raf/features/submit_story/domain/usecases/clear_story_draft_usecase.dart';
import 'package:hekayat_3al_raf/features/submit_story/domain/usecases/get_story_draft_usecase.dart';
import 'package:hekayat_3al_raf/features/submit_story/domain/usecases/save_story_draft_usecase.dart';
import 'package:hekayat_3al_raf/features/submit_story/domain/usecases/submit_story_usecase.dart';
import 'package:hekayat_3al_raf/features/submit_story/presentation/bloc/submit_story_cubit.dart';
import 'package:hekayat_3al_raf/core/helpers/shared_prefs_helper.dart';
import 'package:hekayat_3al_raf/features/stories/data/datasources/i_story_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/stories/data/datasources/story_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/stories/data/repositories/story_repository_impl.dart';
import 'package:hekayat_3al_raf/features/stories/domain/repositories/i_story_repository.dart';
import 'package:hekayat_3al_raf/features/stories/domain/usecases/get_stories_list_usecase.dart';
import 'package:hekayat_3al_raf/features/stories/domain/usecases/get_story_details_usecase.dart';
import 'package:hekayat_3al_raf/features/stories/domain/usecases/get_story_types_usecase.dart';
import 'package:hekayat_3al_raf/features/stories/domain/usecases/vote_story_usecase.dart';
import 'package:hekayat_3al_raf/features/stories/presentation/bloc/stories_feed_cubit.dart';
import 'package:hekayat_3al_raf/features/stories/presentation/bloc/story_details_cubit.dart';
import 'package:hekayat_3al_raf/features/home/data/datasources/home_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/home/data/datasources/i_home_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/home/data/repositories/home_repository_impl.dart';
import 'package:hekayat_3al_raf/features/home/domain/repositories/i_home_repository.dart';
import 'package:hekayat_3al_raf/features/home/domain/usecases/get_home_data_usecase.dart';
import 'package:hekayat_3al_raf/features/home/presentation/bloc/home_cubit.dart';
import 'package:hekayat_3al_raf/features/main/presentation/bloc/main_cubit.dart';

final getIt = GetIt.instance;

void setupDependencyInjection() {
  // ---------------------------------------------------------------------------
  // Core Network Setup
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<Dio>(() => DioFactory.getDio());
  getIt.registerLazySingleton<InetworkHelper>(
    () => NetworkHelper(getIt<Dio>()),
  );

  // ---------------------------------------------------------------------------
  // Home Feature DI Setup (Single BFF API with Isolate & In-Memory Cache)
  // Registered as LazySingleton to enable Splash Pre-fetching and persistent cache
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<IHomeRemoteDataSource>(
    () => HomeRemoteDataSource(getIt<InetworkHelper>()),
  );

  getIt.registerLazySingleton<IHomeRepository>(
    () => HomeRepositoryImpl(getIt<IHomeRemoteDataSource>()),
  );

  getIt.registerLazySingleton<GetHomeDataUseCase>(
    () => GetHomeDataUseCase(getIt<IHomeRepository>()),
  );

  getIt.registerLazySingleton<HomeCubit>(
    () => HomeCubit(getIt<GetHomeDataUseCase>()),
  );

  // Main navigation cubit (singleton for shared tab transitions across screens)
  getIt.registerLazySingleton<MainCubit>(
    () => MainCubit(),
  );

  // ---------------------------------------------------------------------------
  // Ambassador Feature DI Setup
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<IAmbassadorRemoteDataSource>(
    () => AmbassadorRemoteDataSource(getIt<Dio>()),
  );

  getIt.registerLazySingleton<IAmbassadorRepository>(
    () => AmbassadorRepositoryImpl(getIt<IAmbassadorRemoteDataSource>()),
  );

  getIt.registerLazySingleton<GetAmbassadorDetailsUseCase>(
    () => GetAmbassadorDetailsUseCase(getIt<IAmbassadorRepository>()),
  );

  getIt.registerLazySingleton<GetAmbassadorsListUseCase>(
    () => GetAmbassadorsListUseCase(getIt<IAmbassadorRepository>()),
  );

  getIt.registerFactory<AmbassadorDetailsCubit>(
    () => AmbassadorDetailsCubit(
      getIt<GetAmbassadorDetailsUseCase>(),
      getIt<IAmbassadorRepository>(),
    ),
  );

  getIt.registerFactory<AmbassadorsListCubit>(
    () => AmbassadorsListCubit(getIt<GetAmbassadorsListUseCase>()),
  );

  // ---------------------------------------------------------------------------
  // Stories Feature DI Setup
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<IStoryRemoteDataSource>(
    () => StoryRemoteDataSource(getIt<InetworkHelper>()),
  );

  getIt.registerLazySingleton<IStoryRepository>(
    () => StoryRepositoryImpl(getIt<IStoryRemoteDataSource>()),
  );

  getIt.registerLazySingleton<GetStoryDetailsUseCase>(
    () => GetStoryDetailsUseCase(getIt<IStoryRepository>()),
  );

  getIt.registerLazySingleton<VoteStoryUseCase>(
    () => VoteStoryUseCase(getIt<IStoryRepository>()),
  );

  getIt.registerLazySingleton<GetStoriesListUseCase>(
    () => GetStoriesListUseCase(getIt<IStoryRepository>()),
  );

  getIt.registerLazySingleton<GetStoryTypesUseCase>(
    () => GetStoryTypesUseCase(getIt<IStoryRepository>()),
  );

  getIt.registerFactory<StoryDetailsCubit>(
    () => StoryDetailsCubit(
      getIt<GetStoryDetailsUseCase>(),
      getIt<VoteStoryUseCase>(),
    ),
  );

  getIt.registerFactory<StoriesFeedCubit>(
    () => StoriesFeedCubit(
      storiesListUseCase: getIt<GetStoriesListUseCase>(),
      storyTypesUseCase: getIt<GetStoryTypesUseCase>(),
    ),
  );

  // ---------------------------------------------------------------------------
  // Submit Story Feature DI Setup
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<ISubmitStoryLocalDataSource>(
    () => SubmitStoryLocalDataSource(SharedPrefsHelper.instance!),
  );

  getIt.registerLazySingleton<ISubmitStoryRemoteDataSource>(
    () => SubmitStoryRemoteDataSource(getIt<InetworkHelper>()),
  );

  getIt.registerLazySingleton<ISubmitStoryRepository>(
    () => SubmitStoryRepositoryImpl(
      getIt<ISubmitStoryLocalDataSource>(),
      getIt<ISubmitStoryRemoteDataSource>(),
    ),
  );

  getIt.registerLazySingleton<SaveStoryDraftUseCase>(
    () => SaveStoryDraftUseCase(getIt<ISubmitStoryRepository>()),
  );

  getIt.registerLazySingleton<GetStoryDraftUseCase>(
    () => GetStoryDraftUseCase(getIt<ISubmitStoryRepository>()),
  );

  getIt.registerLazySingleton<ClearStoryDraftUseCase>(
    () => ClearStoryDraftUseCase(getIt<ISubmitStoryRepository>()),
  );

  getIt.registerLazySingleton<SubmitStoryUseCase>(
    () => SubmitStoryUseCase(getIt<ISubmitStoryRepository>()),
  );

  getIt.registerFactory<SubmitStoryCubit>(
    () => SubmitStoryCubit(
      getIt<ISubmitStoryRepository>(),
      getIt<SaveStoryDraftUseCase>(),
      getIt<GetStoryDraftUseCase>(),
      getIt<ClearStoryDraftUseCase>(),
      getIt<SubmitStoryUseCase>(),
    ),
  );

  // ---------------------------------------------------------------------------
  // Contact Us Feature DI Setup
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<IContactRemoteDataSource>(
    () => ContactRemoteDataSource(getIt<InetworkHelper>()),
  );

  getIt.registerLazySingleton<IContactRepository>(
    () => ContactRepositoryImpl(getIt<IContactRemoteDataSource>()),
  );

  getIt.registerLazySingleton<SubmitContactMessageUseCase>(
    () => SubmitContactMessageUseCase(getIt<IContactRepository>()),
  );

  getIt.registerFactory<ContactUsCubit>(
    () => ContactUsCubit(getIt<SubmitContactMessageUseCase>()),
  );

  // ---------------------------------------------------------------------------
  // Auth Feature DI Setup
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<IAuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<InetworkHelper>()),
  );

  getIt.registerLazySingleton<IAuthRepository>(
    () => AuthRepositoryImpl(getIt<IAuthRemoteDataSource>()),
  );

  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(getIt<IAuthRepository>()),
  );

  getIt.registerLazySingleton<RegisterUseCase>(
    () => RegisterUseCase(getIt<IAuthRepository>()),
  );

  getIt.registerLazySingleton<RequestPasswordResetUseCase>(
    () => RequestPasswordResetUseCase(getIt<IAuthRepository>()),
  );

  getIt.registerLazySingleton<ConfirmPasswordResetUseCase>(
    () => ConfirmPasswordResetUseCase(getIt<IAuthRepository>()),
  );

  getIt.registerFactory<LoginCubit>(
    () => LoginCubit(getIt<LoginUseCase>()),
  );

  getIt.registerFactory<RegisterCubit>(
    () => RegisterCubit(getIt<RegisterUseCase>()),
  );

  getIt.registerFactory<ResetPasswordCubit>(
    () => ResetPasswordCubit(
      getIt<RequestPasswordResetUseCase>(),
      getIt<ConfirmPasswordResetUseCase>(),
    ),
  );

  // ---------------------------------------------------------------------------
  // Profile Feature DI
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<IProfileRemoteDataSource>(
    () => ProfileRemoteDataSource(getIt<InetworkHelper>()),
  );
  getIt.registerLazySingleton<IProfileRepository>(
    () => ProfileRepositoryImpl(getIt<IProfileRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetProfileUseCase>(
    () => GetProfileUseCase(getIt<IProfileRepository>()),
  );
  getIt.registerLazySingleton<UpdateProfileUseCase>(
    () => UpdateProfileUseCase(getIt<IProfileRepository>()),
  );
  getIt.registerLazySingleton<GetMyStoriesUseCase>(
    () => GetMyStoriesUseCase(getIt<IProfileRepository>()),
  );
  getIt.registerLazySingleton<GetMyMessagesUseCase>(
    () => GetMyMessagesUseCase(getIt<IProfileRepository>()),
  );
  getIt.registerLazySingleton<DeleteAccountUseCase>(
    () => DeleteAccountUseCase(getIt<IProfileRepository>()),
  );
  getIt.registerFactory<ProfileCubit>(
    () => ProfileCubit(
      getIt<GetProfileUseCase>(),
      getIt<UpdateProfileUseCase>(),
    ),
  );
  getIt.registerFactory<MyStoriesCubit>(
    () => MyStoriesCubit(getIt<GetMyStoriesUseCase>()),
  );
  getIt.registerFactory<MyMessagesCubit>(
    () => MyMessagesCubit(getIt<GetMyMessagesUseCase>()),
  );

  // ---------------------------------------------------------------------------
  // Splash & App Config DI Setup
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<ISplashRemoteDataSource>(
    () => SplashRemoteDataSource(getIt<InetworkHelper>()),
  );
  getIt.registerLazySingleton<ISplashRepository>(
    () => SplashRepositoryImpl(getIt<ISplashRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetAppConfigUseCase>(
    () => GetAppConfigUseCase(getIt<ISplashRepository>()),
  );

  // ---------------------------------------------------------------------------
  // Audio Recorder Service DI Setup
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<IAudioRecorderService>(
    () => RecordAudioRecorderService(),
  );

  // ---------------------------------------------------------------------------
  // Audio Player DI Setup (Global Smart Singleton with Auto-Release)
  // Registered as LazySingleton to maintain background playback across screens
  // while internally managing native resource release on idle timeouts.
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<IAudioPlayerService>(
    () => JustAudioPlayerService(),
  );
  getIt.registerLazySingleton<AudioPlayerCubit>(
    () => AudioPlayerCubit(getIt<IAudioPlayerService>()),
  );
  // ---------------------------------------------------------------------------
  // Video Player DI Setup (Single-Instance GPU Factory)
  // Factory ensures a fresh video surface per story without memory leaks.
  // ---------------------------------------------------------------------------
  getIt.registerFactory<DefaultVideoPlayerService>(
    () => DefaultVideoPlayerService(),
  );
  getIt.registerFactory<VideoPlayerCubit>(
    () => VideoPlayerCubit(
      getIt<DefaultVideoPlayerService>(),
      getIt<IAudioPlayerService>(),
    ),
  );

  // ---------------------------------------------------------------------------
  // Podcast Feature DI Setup
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<IPodcastRemoteDataSource>(
    () => PodcastRemoteDataSource(getIt<InetworkHelper>()),
  );
  getIt.registerLazySingleton<IPodcastRepository>(
    () => PodcastRepositoryImpl(getIt<IPodcastRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetPodcastDetailsUseCase>(
    () => GetPodcastDetailsUseCase(getIt<IPodcastRepository>()),
  );
  getIt.registerLazySingleton<GetPodcastsListUseCase>(
    () => GetPodcastsListUseCase(getIt<IPodcastRepository>()),
  );
  getIt.registerFactory<PodcastDetailsCubit>(
    () => PodcastDetailsCubit(getIt<GetPodcastDetailsUseCase>()),
  );
  getIt.registerFactory<PodcastsListCubit>(
    () => PodcastsListCubit(getIt<GetPodcastsListUseCase>()),
  );

  // ---------------------------------------------------------------------------
  // Moments Feature DI Setup
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<IMomentsRemoteDataSource>(
    () => MomentsRemoteDataSource(getIt<InetworkHelper>()),
  );
  getIt.registerLazySingleton<IMomentsRepository>(
    () => MomentsRepositoryImpl(getIt<IMomentsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetMomentsListUseCase>(
    () => GetMomentsListUseCase(getIt<IMomentsRepository>()),
  );
  getIt.registerLazySingleton<GetMomentDetailsUseCase>(
    () => GetMomentDetailsUseCase(getIt<IMomentsRepository>()),
  );
  getIt.registerFactory<MomentsListCubit>(
    () => MomentsListCubit(getIt<GetMomentsListUseCase>()),
  );
  getIt.registerFactory<MomentDetailsCubit>(
    () => MomentDetailsCubit(getIt<GetMomentDetailsUseCase>()),
  );

  // ---------------------------------------------------------------------------
  // Theater Feature DI Setup (Reuses Moments pipeline via 'theater' endpoint)
  // ---------------------------------------------------------------------------
  const theaterInstance = 'theater';
  getIt.registerLazySingleton<IMomentsRemoteDataSource>(
    () => MomentsRemoteDataSource(
      getIt<InetworkHelper>(),
      endpoint: 'theater',
    ),
    instanceName: theaterInstance,
  );
  getIt.registerLazySingleton<IMomentsRepository>(
    () => MomentsRepositoryImpl(
      getIt<IMomentsRemoteDataSource>(instanceName: theaterInstance),
    ),
    instanceName: theaterInstance,
  );
  getIt.registerLazySingleton<GetMomentsListUseCase>(
    () => GetMomentsListUseCase(
      getIt<IMomentsRepository>(instanceName: theaterInstance),
    ),
    instanceName: theaterInstance,
  );
  getIt.registerLazySingleton<GetMomentDetailsUseCase>(
    () => GetMomentDetailsUseCase(
      getIt<IMomentsRepository>(instanceName: theaterInstance),
    ),
    instanceName: theaterInstance,
  );
  getIt.registerFactory<MomentsListCubit>(
    () => MomentsListCubit(
      getIt<GetMomentsListUseCase>(instanceName: theaterInstance),
    ),
    instanceName: theaterInstance,
  );
  getIt.registerFactory<MomentDetailsCubit>(
    () => MomentDetailsCubit(
      getIt<GetMomentDetailsUseCase>(instanceName: theaterInstance),
    ),
    instanceName: theaterInstance,
  );

  // ---------------------------------------------------------------------------
  // News Feature DI Setup
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<INewsRemoteDataSource>(
    () => NewsRemoteDataSource(getIt<InetworkHelper>()),
  );
  getIt.registerLazySingleton<INewsRepository>(
    () => NewsRepositoryImpl(getIt<INewsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetNewsListUseCase>(
    () => GetNewsListUseCase(getIt<INewsRepository>()),
  );
  getIt.registerLazySingleton<GetNewsDetailsUseCase>(
    () => GetNewsDetailsUseCase(getIt<INewsRepository>()),
  );
  getIt.registerFactory<NewsListCubit>(
    () => NewsListCubit(getIt<GetNewsListUseCase>()),
  );
  getIt.registerFactory<NewsDetailsCubit>(
    () => NewsDetailsCubit(getIt<GetNewsDetailsUseCase>()),
  );

  // ---------------------------------------------------------------------------
  // Regions Feature DI Setup
  // ---------------------------------------------------------------------------
  getIt.registerLazySingleton<IRegionsRemoteDataSource>(
    () => RegionsRemoteDataSource(getIt<InetworkHelper>()),
  );
  getIt.registerLazySingleton<IRegionsRepository>(
    () => RegionsRepositoryImpl(getIt<IRegionsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetRegionDetailsUseCase>(
    () => GetRegionDetailsUseCase(getIt<IRegionsRepository>()),
  );
  getIt.registerFactory<RegionDetailsCubit>(
    () => RegionDetailsCubit(getIt<GetRegionDetailsUseCase>()),
  );
}
