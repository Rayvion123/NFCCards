import 'dart:math';

import 'package:digital_business_card/enums/card_type.dart';
import 'package:digital_business_card/helpers/extensions.dart';
import 'package:digital_business_card/models/digital_model.dart';
import 'package:digital_business_card/models/event_model.dart';
import 'package:digital_business_card/models/influencer_model.dart';
import 'package:digital_business_card/models/venue_model.dart';
import 'package:digital_business_card/view/business_card_1.dart';
import 'package:digital_business_card/view/business_card_2.dart';
import 'package:digital_business_card/view/business_card_3.dart';
import 'package:digital_business_card/view/business_review_view.dart';
import 'package:digital_business_card/view/cards_list_view.dart';
import 'package:digital_business_card/view/create_business_card_view.dart';
import 'package:digital_business_card/view/create_event_flyer_view.dart';
import 'package:digital_business_card/view/create_influencer_card_view.dart';
import 'package:digital_business_card/view/create_links_view.dart';
import 'package:digital_business_card/view/create_pet_info_view.dart';
import 'package:digital_business_card/view/create_review_card_view.dart';
import 'package:digital_business_card/view/create_venue_info_view.dart';
import 'package:digital_business_card/view/dashboard_view.dart';
import 'package:digital_business_card/view/digital_flyer_view.dart';
import 'package:digital_business_card/view/digital_link_view.dart';
import 'package:digital_business_card/view/home_view.dart';
import 'package:digital_business_card/view/influencer_profile_view.dart';
import 'package:digital_business_card/view/login_view.dart';
import 'package:digital_business_card/view/pet_profile_view.dart';
import 'package:digital_business_card/view/splash_view.dart';
import 'package:digital_business_card/view/venue_info_view.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'models/business_model.dart';
import 'models/pet_model.dart';
import 'models/review_model.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(path: '/', builder: (context, state) => const SplashView()),

    GoRoute(path: AppPaths.login, builder: (context, state) => LoginView()),

    GoRoute(
      name: AppPaths.pet,
      path: AppPaths.pet,
      builder: (context, state) {
        final id = state.uri.queryParameters['id'];
        return PetProfileView(id: id);
      },
    ),

    GoRoute(
      name: AppPaths.digital,
      path: AppPaths.digital,
      builder: (context, state) {
        final id = state.uri.queryParameters['id'];
        return DigitalLinksView(id: id);
      },
    ),
    GoRoute(
      name: AppPaths.review,
      path: AppPaths.review,
      builder: (context, state) {
        final id = state.uri.queryParameters['id'];
        return BusinessReviewView(id: id);
      },
    ),

    GoRoute(
      path: AppPaths.dashboard,
      builder: (context, state) => DashboardView(),
    ),
    GoRoute(
      path: AppPaths.createPetInfo,
      name: AppPaths.createPetInfo,
      builder: (context, state) {
        final petModel = state.extra as PetModel?;
        return CreatePetInfoView(petModel: petModel);
      },
    ),
    GoRoute(
      path: AppPaths.createVenueInfoView,
      name: AppPaths.createVenueInfoView,
      builder: (context, state) {
        final venueModel = state.extra as VenueModel?;
        return CreateVenueInfoView(venueModel: venueModel);
      },
    ),
    GoRoute(
      path: AppPaths.createLinksView,
      name: AppPaths.createLinksView,
      builder: (context, state) {
        final digitalModel = state.extra as DigitalModel?;
        return CreateLinksView(digitalModel: digitalModel);
      },
    ),
    GoRoute(
      path: AppPaths.createReviewCardView,
      name: AppPaths.createReviewCardView,
      builder: (context, state) {
        final reviewModel = state.extra as ReviewModel?;
        return CreateReviewCardView(reviewModel: reviewModel);
      },
    ),
    GoRoute(
      path: AppPaths.createEventFlyerView,
      name: AppPaths.createEventFlyerView,
      builder: (context, state) {
        final eventModel = state.extra as EventModel?;
        return CreateEventFlyerView(eventModel: eventModel);
      },
    ),
    GoRoute(
      path: AppPaths.createInfluencerCardView,
      name: AppPaths.createInfluencerCardView,
      builder: (context, state) {
        final influencerModel = state.extra as InfluencerModel?;
        return CreateInfluencerCardView(influencerModel: influencerModel);
      },
    ),
    GoRoute(
      path: AppPaths.createBusinessCardView,
      name: AppPaths.createBusinessCardView,
      builder: (context, state) {
        final businessModel = state.extra as BusinessModel?;
        return CreateBusinessCardView(businessModel: businessModel);
      },
    ),
    GoRoute(
      path: AppPaths.cardsListView,
      builder: (context, state) {
        CardType cartType = state.extra as CardType;
        return CardsListView(cardType: cartType);
      },
    ),
    GoRoute(
      name: AppPaths.businessCard1,
      path: AppPaths.businessCard1,
      builder: (context, state) {
        final id = state.uri.queryParameters['id'];
        return BusinessCard1(id: id);
      },
    ),
    GoRoute(
      name: AppPaths.businessCard2,
      path: AppPaths.businessCard2,
      builder: (context, state) {
        final id = state.uri.queryParameters['id'];
        return BusinessCard2(id: id);
      },
    ),
    GoRoute(
      name: AppPaths.businessCard3,
      path: AppPaths.businessCard3,
      builder: (context, state) {
        final id = state.uri.queryParameters['id'];
        return BusinessCard3(id: id);
      },
    ),
    GoRoute(
      name: AppPaths.venue,
      path: AppPaths.venue,
      builder: (context, state) {
        final id = state.uri.queryParameters['id'];
        return VenueInfoView(id: id);
      },
    ),
    GoRoute(
      name: AppPaths.influencer,
      path: AppPaths.influencer,
      builder: (context, state) {
        final id = state.uri.queryParameters['id'];
        return InfluencerProfileView(id: id);
      },
    ),
    GoRoute(
      name: AppPaths.event,
      path: AppPaths.event,
      builder: (context, state) {
        final id = state.uri.queryParameters['id'];
        return DigitalFlyerView(id: id);
      },
    ),
    GoRoute(
      name: AppPaths.homeView,
      path: AppPaths.homeView,
      builder: (context, state) {
        return HomeView();
      },
    ),
  ],

  redirect: (context, state) {
    final location = state.matchedLocation;

    // WEB LOGIC
    if (kIsWeb) {
      const webAllowedRoutes = {
        AppPaths.pet,
        AppPaths.digital,
        AppPaths.venue,
        AppPaths.event,
        AppPaths.review,
        AppPaths.influencer,
        AppPaths.businessCard1,
        AppPaths.login,
      };

      // allow public pages
      if (webAllowedRoutes.contains(location)) return null;

      // otherwise block
      return '/web-error';
    }

    return null;
  },

  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.block, size: 64, color: Colors.red),
          SizedBox(height: 16),
          Text('This page is not available').regular(fontSize: 18),
        ],
      ),
    ),
  ),
);

class AppPaths {
  static const dashboard = '/dashboard';
  static const createPetInfo = '/createPetInfo';
  static const createVenueInfoView = '/createVenueInfoView';
  static const createLinksView = '/createLinksView';
  static const createReviewCardView = '/createReviewCardView';
  static const createEventFlyerView = '/createEventFlyerView';
  static const createInfluencerCardView = '/createInfluencerCardView';
  static const createBusinessCardView = '/createBusinessCardView';
  static const cardsListView = '/cardsListView';
  static const login = '/login';
  static const pet = '/pet';
  static const digital = '/digital';
  static const review = '/review';
  static const businessCard1 = '/businessCard1';
  static const businessCard2 = '/businessCard2';
  static const businessCard3 = '/businessCard3';
  static const venue = '/venue';
  static const event = '/event';
  static const influencer = '/influencer';
  static const homeView = '/homeView';
}
