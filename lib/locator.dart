import 'package:digital_business_card/provider/business_card_provider.dart';
import 'package:digital_business_card/provider/business_review_provider.dart';
import 'package:digital_business_card/provider/card_list_provider.dart';
import 'package:digital_business_card/provider/create_business_card_provider.dart';
import 'package:digital_business_card/provider/create_event_flyer_provider.dart';
import 'package:digital_business_card/provider/create_influencer_card_provider.dart';
import 'package:digital_business_card/provider/create_links_provider.dart';
import 'package:digital_business_card/provider/create_pet_info_provider.dart';
import 'package:digital_business_card/provider/create_review_provider.dart';
import 'package:digital_business_card/provider/create_venue_info_provider.dart';
import 'package:digital_business_card/provider/dashboard_provider.dart';
import 'package:digital_business_card/provider/digital_flyer_provider.dart';
import 'package:digital_business_card/provider/digital_link_provider.dart';
import 'package:digital_business_card/provider/influencer_provider.dart';
import 'package:digital_business_card/provider/login_provider.dart';
import 'package:digital_business_card/provider/pet_profile_provider.dart';
import 'package:digital_business_card/provider/profile_provider.dart';
import 'package:digital_business_card/provider/read_write_nfc_provider.dart';
import 'package:digital_business_card/provider/splash_provider.dart';
import 'package:digital_business_card/provider/venue_info_provider.dart';
import 'package:digital_business_card/services/api.dart';
import 'package:digital_business_card/services/interceptor.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

GetIt locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton(() => Api());
  locator.registerFactory(() => DashboardProvider());
  locator.registerFactory(() => LoginProvider());
  locator.registerFactory(() => ProfileProvider());
  locator.registerFactory(() => SplashProvider());
  locator.registerFactory(() => CreatePetInfoProvider());
  locator.registerFactory(() => CreateLinksProvider());
  locator.registerFactory(() => ReadWriteNfcProvider());
  locator.registerFactory(() => CreateVenueInfoProvider());
  locator.registerFactory(() => CreateEventFlyerProvider());
  locator.registerFactory(() => CreateInfluencerCardProvider());
  locator.registerFactory(() => CreateBusinessCardProvider());
  locator.registerFactory(() => CardListProvider());
  locator.registerFactory(() => BusinessCardProvider());
  locator.registerFactory(() => PetProfileProvider());
  locator.registerFactory(() => InfluencerProvider());
  locator.registerFactory(() => VenueInfoProvider());
  locator.registerFactory(() => DigitalFlyerProvider());
  locator.registerFactory(() => DigitalLinkProvider());
  locator.registerFactory(() => CreateReviewProvider());
  locator.registerFactory(() => BusinessReviewProvider());

  locator.registerLazySingleton<Dio>(() {
    Dio dio = Dio();
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    dio.interceptors.add(AuthInterceptor());
    return dio;
  });
}
