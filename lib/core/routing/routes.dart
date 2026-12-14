class Routes {
  static const String splash = '/';
  static const String home = '/home';
  static const String storyDetails = '/story-details';
  static const String ambassadorDetails = '/ambassador-details';
  static const String submitStoryForm = '/submit-story-form';
  static const String contactUs = '/contact-us';
  static const String webView = '/web-view';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String myStories = '/my-stories';
  static const String myMessages = '/my-messages';
  static const String podcastDetails = '/podcast-details';
  static const String podcasts = '/podcasts';
  static const String momentViewer = '/moment-viewer';
  static const String momentDetails = '/moment-details';
  static const String moments = '/moments';
  static const String theaterDetails = '/theater-details';
  static const String theater = '/theater';
  static const String newsDetails = '/news-details';
  static const String news = '/news';
  static const String regionDetails = '/region-details';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Deep link routes
  static const String storyDeepLink = '/:lang/stories/:id';
  static const String podcastDeepLink = '/:lang/podcast/:id';
  static const String momentDeepLink = '/:lang/moments/:id';
  static const String theaterDeepLink = '/:lang/theater/:id';
}
