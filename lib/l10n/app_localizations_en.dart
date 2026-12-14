// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'CivicNet';

  @override
  String get homeTitle => 'Home';

  @override
  String get discoverTitle => 'Discover';

  @override
  String get communityTitle => 'Community';

  @override
  String get eventsTitle => 'Events';

  @override
  String get profileTitle => 'Profile';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageTitle => 'Language';

  @override
  String get chooseLanguage => 'Choose your language';

  @override
  String get english => 'English';

  @override
  String get hindi => 'Hindi';

  @override
  String get appearance => 'Appearance';

  @override
  String get theme => 'Theme';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get support => 'Support';

  @override
  String get howItWorks => 'How CivicNet Works';

  @override
  String get faq => 'FAQ';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get security => 'Security';

  @override
  String get biometricLogin => 'Biometric Login';

  @override
  String get biometricDescription =>
      'Use Face ID / Fingerprint to log in securely';

  @override
  String get account => 'Account';

  @override
  String get helpHistory => 'Help History';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get about => 'About';

  @override
  String get version => 'Version';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get verifyPassword =>
      'Please verify your password to enable biometric login.';

  @override
  String get password => 'Password';

  @override
  String get cancel => 'Cancel';

  @override
  String get enable => 'Enable';

  @override
  String get findMatches => 'Finding matches near you...';

  @override
  String get searchHelp => 'Search help requests...';

  @override
  String get searchNews => 'Search news feed...';

  @override
  String get noRequests => 'No Requests Nearby';

  @override
  String get noRequestsDescription =>
      'There are no open help requests in your area right now. Be the first to post one!';

  @override
  String get refresh => 'Refresh';

  @override
  String get postRequest => 'Post a Request';

  @override
  String get activePolls => 'Active Polls';

  @override
  String pollsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Active Polls',
      one: '1 Active Poll',
    );
    return '$_temp0';
  }

  @override
  String get findYourGuild => 'Find Your Guild';

  @override
  String get seeAll => 'See All';

  @override
  String get communityCommitment => 'Community Commitment';

  @override
  String get safetyDescription =>
      'CivicNet is committed to community safety. Requests and events are always free, and we never ask for money for them. Pro is optional and only adds AI features.';

  @override
  String get learnMoreSafety => 'Learn More About Safety';

  @override
  String get couldNotLoadProfile => 'Could not load profile';

  @override
  String get retry => 'Retry';

  @override
  String get noName => 'No Name Set';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get noEmail => 'No email';

  @override
  String get verifiedLeader => 'Verified Leader';

  @override
  String get eliteHelper => 'Elite Helper';

  @override
  String get trustedHelper => 'Trusted Helper';

  @override
  String get activeMember => 'Active Member';

  @override
  String get newMember => 'New Member';

  @override
  String get helps => 'Helps';

  @override
  String get rating => 'Rating';

  @override
  String get points => 'Points';

  @override
  String get skills => 'Skills';

  @override
  String get add => 'Add';

  @override
  String get addSkillsDescription =>
      'Add skills so helpers can find you faster';

  @override
  String get adminControlPanel => 'Admin Control Panel';

  @override
  String get verifiedLeaderStatus => 'Verified Leader Status';

  @override
  String get commitmentSafety => 'Our Commitment & Safety';

  @override
  String get appSettings => 'App Settings';

  @override
  String get supportChat => 'Support Chat';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirm => 'Log out?';

  @override
  String get logoutDescription =>
      'Are you sure you want to log out of CivicNet?';

  @override
  String get civicKarma => 'Civic Karma';

  @override
  String get score => 'Score';

  @override
  String get achievements => 'Achievements';

  @override
  String get noBadges => 'No badges earned yet. Keep helping the community!';

  @override
  String get categories => 'Categories';

  @override
  String get techSupport => 'Tech Support';

  @override
  String get household => 'Household';

  @override
  String get emergency => 'Emergency';

  @override
  String get education => 'Education';

  @override
  String get health => 'Health';

  @override
  String get transport => 'Transport';

  @override
  String get errands => 'Errands';

  @override
  String get other => 'Other';

  @override
  String get localEventsUpdates => 'Local events and updates';

  @override
  String get upcoming => 'Upcoming';

  @override
  String get past => 'Past';

  @override
  String get noUpcomingEvents => 'No Upcoming Events';

  @override
  String get noPastEvents => 'No Past Events';

  @override
  String get firstToOrganize => 'Be the first to organize a local gathering!';

  @override
  String get postAnEvent => 'Post an Event';

  @override
  String get myActivity => 'My Activity';

  @override
  String get myRequests => 'My Requests';

  @override
  String get volunteering => 'Volunteering';

  @override
  String get noActiveRequests => 'No Active Requests';

  @override
  String get noRequestsLately =>
      'You haven\'t posted any help requests lately.';

  @override
  String get notVolunteeringYet => 'Not Volunteering Yet';

  @override
  String get offerHelpToSee =>
      'Offer help on community requests to see them here.';

  @override
  String get accepted => 'Accepted';

  @override
  String get notSelected => 'Not Selected for This One';

  @override
  String get awaitingReview => 'Awaiting Review';

  @override
  String appliedAt(String time) {
    return 'Applied $time';
  }

  @override
  String postedBy(String name) {
    return 'Posted by $name';
  }

  @override
  String get login => 'Login';

  @override
  String get signup => 'Sign Up';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get dontHaveAccount => 'Don\'t have an account? Sign Up';

  @override
  String get alreadyHaveAccount => 'Already have an account? Login';

  @override
  String get welcomeBack => 'Welcome Back!';

  @override
  String get signInToContinue =>
      'Sign in to continue connecting with your community.';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get enterEmail => 'Please enter your email';

  @override
  String get enterPassword => 'Please enter your password';

  @override
  String get biometricLoginReason => 'Log in securely with your biometrics';

  @override
  String biometricLoginFailed(String error) {
    return 'Biometric Login Failed: $error';
  }

  @override
  String get noCredentialsFound =>
      'No credentials found. Please log in manually and re-enable Biometrics.';

  @override
  String get loginWithBiometrics => 'Login with Biometrics';

  @override
  String get createAccount => 'Create Account';

  @override
  String get joinCommunity => 'Join your community to help and be helped.';

  @override
  String get fullName => 'Full Name';

  @override
  String get enterName => 'Please enter your name';

  @override
  String get nameTooShort => 'Name must be at least 3 characters';

  @override
  String get enterPasswordSignup => 'Please enter a password';

  @override
  String get passwordTooShort => 'At least 8 characters required';

  @override
  String get passwordUppercase => 'Needs an uppercase letter';

  @override
  String get passwordLowercase => 'Needs a lowercase letter';

  @override
  String get passwordNumber => 'Needs a number';

  @override
  String agreeTerms(String terms) {
    return 'By continuing, I agree to $terms';
  }

  @override
  String get termsAndConditions => 'Terms and Conditions';

  @override
  String postedByTime(String name, String time) {
    return '$name • $time';
  }

  @override
  String get tech => 'Tech';

  @override
  String get general => 'General';

  @override
  String get atLeast8Chars => 'At least 8 characters';

  @override
  String get oneUppercase => 'At least one uppercase letter (A–Z)';

  @override
  String get oneLowercase => 'At least one lowercase letter (a–z)';

  @override
  String get oneNumber => 'At least one number (0–9)';

  @override
  String get resetLinkResent => 'Reset link resent successfully!';

  @override
  String get noWorriesReset =>
      'No worries! Enter your registered email and we\'ll send you a secure reset link.';

  @override
  String get enterValidEmail => 'Please enter a valid email';

  @override
  String get sendResetLink => 'Send Reset Link';

  @override
  String get backToLogin => 'Back to Login';

  @override
  String get checkYourInbox => 'Check your inbox!';

  @override
  String resetSentTo(String email) {
    return 'We sent a password reset link to\n$email';
  }

  @override
  String get linkExpires => 'The link expires in 60 minutes.';

  @override
  String get didntReceive => 'Didn\'t receive it? Resend';

  @override
  String get setNewPassword => 'Set New Password';

  @override
  String get enterNewPassword => 'Enter a new password for your account.';

  @override
  String get newPassword => 'New Password';

  @override
  String get enterNewPasswordError => 'Please enter a new password';

  @override
  String get passwordLengthError => 'Password must be at least 6 characters';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get updatePassword => 'Update Password';

  @override
  String get passwordUpdated => 'Password updated! Please log in.';

  @override
  String get somethingWentWrong => 'Something went wrong. Please try again.';

  @override
  String get eventLabel => 'EVENT';

  @override
  String attendingCount(int count) {
    return '$count attending';
  }

  @override
  String attendedCount(int count) {
    return '$count attended';
  }

  @override
  String get ended => 'Ended';

  @override
  String get rsvp => 'RSVP';

  @override
  String get attending => 'Attending';

  @override
  String get eventEndedLabel => 'Event Ended';

  @override
  String get attendingLabel => 'Attending';

  @override
  String get rsvpNow => 'RSVP Now';

  @override
  String get noDescription => 'No description available.';

  @override
  String membersCount(int count) {
    return '$count members';
  }

  @override
  String get joined => 'Joined';

  @override
  String get join => 'Join';

  @override
  String get communityPollLabel => 'COMMUNITY POLL';

  @override
  String daysLeft(int count) {
    return '$count days left';
  }

  @override
  String votesCountSummary(int count) {
    return '$count votes';
  }

  @override
  String get sourceInformation => 'Source Information';

  @override
  String get readMore => 'Read More';

  @override
  String get superAdminActions => 'Super Admin Actions:';

  @override
  String get adminActions => 'Admin Actions:';

  @override
  String get unverify => 'Unverify';

  @override
  String get verify => 'Verify';

  @override
  String get delete => 'Delete';

  @override
  String get deleteRequestTitle => 'Delete this request?';

  @override
  String get deleteRequestMessage =>
      'It will be removed for everyone, including anyone who offered to help. This cannot be undone.';

  @override
  String get deleteAnnouncementTitle => 'Delete Announcement?';

  @override
  String get deleteAnnouncementContent => 'This action cannot be undone.';

  @override
  String get announcementDeleted => 'Announcement deleted';

  @override
  String get announcementVerified => 'Announcement verified';

  @override
  String get verificationRemoved => 'Verification removed';

  @override
  String actionFailed(String error) {
    return 'Action failed: $error';
  }

  @override
  String get enableLocation => 'Enable Location';

  @override
  String get notNow => 'Not Now';

  @override
  String get allowAccess => 'Continue';

  @override
  String get deletePoll => 'Delete Poll';

  @override
  String get deletePollConfirm =>
      'Are you sure you want to delete this poll? This action cannot be undone.';

  @override
  String get appFeedback => 'App Feedback';

  @override
  String get feedbackHint => 'What can we improve? What do you love?';

  @override
  String get createPoll => 'Create Poll';

  @override
  String get question => 'Question';

  @override
  String get pollQuestionHint => 'e.g., Should we install more solar lights?';

  @override
  String get descriptionOptional => 'Description (Optional)';

  @override
  String get pollDescriptionHint => 'Provide context for this poll...';

  @override
  String get options => 'Options';

  @override
  String get addOption => 'Add Option';

  @override
  String optionHint(int index) {
    return 'Option $index';
  }

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get blockedUserMessage => 'You have blocked this user.';

  @override
  String get unblockToChat => 'Unblock to chat';

  @override
  String get userProfile => 'User Profile';

  @override
  String get blockUser => 'Block User';

  @override
  String get blockAndReport => 'Block and Report';

  @override
  String get unblockUser => 'Unblock User';

  @override
  String get blockUserConfirm => 'Block User?';

  @override
  String get searchConversationsHint => 'Search conversations...';

  @override
  String get reportHint => 'Spam, harassment, etc.';

  @override
  String get typeMessageHint => 'Type your message...';

  @override
  String get deleteAccountConfirm => 'DELETE';

  @override
  String get verificationRoleHint =>
      'Describe your role or contributions to the community...';

  @override
  String get createAnnouncement => 'Create Announcement';

  @override
  String get announcementTitleHint => 'Enter announcement title...';

  @override
  String get announcementContentHint => 'What\'s the news?';

  @override
  String get announcementSourceHint =>
      'Provide a link or source of information...';

  @override
  String get createRequest => 'Create Help Request';

  @override
  String get requestTitleHint => 'Title (e.g., Leaky Faucet)';

  @override
  String get requestDescriptionHint => 'Describe your issue in detail...';

  @override
  String get createEvent => 'Create Event';

  @override
  String get eventTitleHint => 'Event Title (e.g., Park Cleanup)';

  @override
  String get eventDescriptionHint => 'Describe what\'s happening...';

  @override
  String get locationNameHint => 'Location Name (e.g., Central Park)';

  @override
  String get peopleAttended => 'people attended';

  @override
  String get peopleAttending => 'people are attending';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get pollCreationIntro =>
      'Gather community input on local initiatives.';

  @override
  String get maxOptionsAllowed => 'Maximum 5 options allowed';

  @override
  String get pollCreatedSuccessfully => 'Poll created successfully!';

  @override
  String get failedToCreatePoll => 'Failed to create poll';

  @override
  String get categoryAll => 'All';

  @override
  String get categoryRecommended => 'Recommended';

  @override
  String get categoryTechSupport => 'Tech Support';

  @override
  String get categoryHousehold => 'Household';

  @override
  String get categoryEmergency => 'Emergency';

  @override
  String get categoryEducation => 'Education';

  @override
  String get categoryGeneral => 'General';

  @override
  String get bestMatch => 'Best Match';

  @override
  String get goodMatch => 'Good Match';

  @override
  String get match => 'Match';

  @override
  String get description => 'Description';

  @override
  String get communityHelpers => 'Community Helpers';

  @override
  String get viewAll => 'View All';

  @override
  String get nearbyMembersHelp => 'Nearby members who might be able to help.';

  @override
  String get requester => 'Requester';

  @override
  String get approximateLocation => 'Approximate Location';

  @override
  String get applicationAccepted => 'Application Accepted!';

  @override
  String get interestSent => 'Interest Sent (Pending)';

  @override
  String get taskCompleted => 'Task Completed!';

  @override
  String earnedPoints(int count) {
    return 'You earned $count points for helping out.';
  }

  @override
  String get noHelpersYet => 'No helpers available yet';

  @override
  String get beTheFirstHelper => 'Be the first to join the community!';

  @override
  String get checkBackLater => 'Check back later for community helpers!';

  @override
  String get communicateWithRequester =>
      'You can now communicate with the requester.';

  @override
  String get chatWithRequester => 'Chat with Requester';

  @override
  String get imInterested => 'I\'m Interested';

  @override
  String get requestNoLongerOpen =>
      'This request is no longer open for applications.';

  @override
  String get yourRequest => 'This is your request';

  @override
  String get interestShown => 'No interest shown yet.';

  @override
  String helpsCount(int count) {
    return '$count helps';
  }

  @override
  String get enjoyingApp => 'Enjoying Civic Net?';

  @override
  String get feedbackDescription =>
      'Your feedback is invaluable to us. Would you like to share your thoughts or suggest improvements?';

  @override
  String get maybeLater => 'Maybe Later';

  @override
  String get giveFeedback => 'Give Feedback';

  @override
  String get locationPermissionTitle => 'Enable Location';

  @override
  String get locationPermissionDesc =>
      'To connect you with help requests and community matches in your immediate neighborhood, CivicNet requires location access.';

  @override
  String get communityEvent => 'COMMUNITY EVENT';

  @override
  String get aboutThisEvent => 'About this event';

  @override
  String get organizer => 'Organizer';

  @override
  String get communityMember => 'Community Member';

  @override
  String get comments => 'Comments';

  @override
  String itemsCount(int count) {
    return '$count items';
  }

  @override
  String get writeReply => 'Write a reply...';

  @override
  String get askSomething => 'Ask something...';

  @override
  String get onlyAttendingCanChat =>
      'Only people attending this event can send messages.';

  @override
  String get noCommentsBeFirst => 'No comments yet. Be the first to ask!';

  @override
  String get deleteEvent => 'Delete Event';

  @override
  String get deleteEventConfirm =>
      'Are you sure you want to delete this event? This action cannot be undone.';

  @override
  String get eventDeletedSuccess => 'Event deleted successfully';

  @override
  String get host => 'HOST';

  @override
  String get reply => 'Reply';

  @override
  String get replyingTo => 'Replying to ';

  @override
  String get tapToSeeOnMap => 'Tap to see on map';

  @override
  String get locationSelectedOnMap => 'Location selected on map';

  @override
  String get eventPostedSuccess => 'Event posted successfully!';

  @override
  String get eventPostedError => 'Failed to post event. Please try again.';

  @override
  String get postAnEventTitle => 'Post an Event';

  @override
  String get eventDetails => 'Event Details';

  @override
  String get required => 'Required';

  @override
  String get whenAndWhere => 'When & Where';

  @override
  String get dateLabel => 'Date';

  @override
  String get timeLabel => 'Time';

  @override
  String get selectLocationOnMap => 'Select exact location on map';

  @override
  String get changeLocationOnMap => 'Change location on map';

  @override
  String selectedLocation(String lat, String lng) {
    return 'Selected: $lat, $lng';
  }

  @override
  String get locationPermissionRequired => 'Location permissions are required.';

  @override
  String get gpsDisabled => 'GPS is disabled. Please enable it.';

  @override
  String locationFetchFailed(String error) {
    return 'Location fetch failed: $error';
  }

  @override
  String get preciseLocationFetchFailed =>
      'Could not get your precise location.';

  @override
  String get locationNotFoundDefault =>
      'Could not find your location. Defaulting to India.';

  @override
  String get selectLocationTitle => 'Select Location';

  @override
  String get confirmAllCaps => 'CONFIRM';

  @override
  String get tapOnMapToSelectLocation =>
      'Tap on the map to select a precise location for your event.';

  @override
  String get confirmLocation => 'Confirm Location';

  @override
  String get beta => 'BETA';

  @override
  String get vpnWarningTitle => 'VPN Detected';

  @override
  String get vpnWarningDesc =>
      'An active VPN may prevent us from accurately finding help requests near you. For the best experience, consider disabling it while using CivicNet.';

  @override
  String get paywallTitle => 'CivicNet Pro';

  @override
  String get paywallSubtitle =>
      'Unlimited AI to get more done for your neighborhood';

  @override
  String get paywallBenefitAssistant => 'Unlimited Aura AI assistant';

  @override
  String get paywallBenefitVoice => 'Create requests by voice with AI';

  @override
  String get paywallBenefitBriefing => 'Daily AI community briefing';

  @override
  String get paywallBenefitSupport => 'Smarter AI support replies';

  @override
  String get paywallBestValue => 'Best value';

  @override
  String get paywallPerMonth => 'per month';

  @override
  String get paywallPerYear => 'per year';

  @override
  String paywallPriceLine(String price, String period) {
    return '$price $period';
  }

  @override
  String paywallTrialPriceLine(int days, String price, String period) {
    return '$days-day free trial, then $price $period';
  }

  @override
  String get paywallCtaTrial => 'Start free trial';

  @override
  String get paywallCtaSubscribe => 'Subscribe';

  @override
  String get paywallRestore => 'Restore purchases';

  @override
  String get paywallDisclosure =>
      'Payment is charged to your Apple ID or Google account at confirmation of purchase. The subscription renews automatically unless it is cancelled at least 24 hours before the end of the current period. You can manage or cancel it in your account settings after purchase.';

  @override
  String get paywallUnavailable =>
      'Subscriptions aren\'t available right now. Please try again later.';

  @override
  String get paywallLoadFailed =>
      'Couldn\'t load the plans. Check your connection and try again.';

  @override
  String get paywallRetry => 'Try again';

  @override
  String get paywallPurchaseFailed =>
      'The purchase didn\'t go through. Please try again.';

  @override
  String get paywallRestoreFailed =>
      'Couldn\'t restore purchases. Please try again.';

  @override
  String get paywallNothingToRestore => 'No previous purchases were found.';

  @override
  String get paywallWelcome => 'Welcome to CivicNet Pro!';

  @override
  String get paywallProActive => 'You\'re a CivicNet Pro member';

  @override
  String get paywallProTrialing => 'Free trial active';

  @override
  String paywallRenewsOn(String date) {
    return 'Renews on $date';
  }

  @override
  String paywallEndsOn(String date) {
    return 'Ends on $date. You keep Pro until then.';
  }

  @override
  String get paywallManage => 'Manage subscription';

  @override
  String paywallTrialEndsCharge(String date) {
    return 'Your trial ends on $date. You\'ll be charged then unless you cancel.';
  }

  @override
  String paywallTrialEndsNoCharge(String date) {
    return 'Your trial ends on $date. You won\'t be charged.';
  }

  @override
  String get paywallManageHint =>
      'Cancel or change your plan in your App Store settings.';

  @override
  String get upgradeQuotaMessage =>
      'You\'ve used your free AI actions for this month. Upgrade to CivicNet Pro for unlimited AI.';

  @override
  String get upgradeCta => 'See Pro plans';

  @override
  String get upgradeNotNow => 'Not now';

  @override
  String get settingsProTitle => 'CivicNet Pro';

  @override
  String get settingsProSubtitleFree => 'Unlimited AI assistant and more';

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get proBadgeLabel => 'CivicNet Pro member';

  @override
  String aiQuotaRemaining(int remaining, int limit) {
    return '$remaining of $limit free AI actions left this month';
  }

  @override
  String get sosTooltip => 'Emergency SOS';

  @override
  String get sosSheetTitle => 'Do you need help right now?';

  @override
  String get sosCallFirst =>
      'If you are in danger, call the emergency services first.';

  @override
  String sosCallNumber(String number) {
    return 'Call $number';
  }

  @override
  String get sosDisclaimer =>
      'CivicNet connects you with neighbors. It is not an emergency service, and nobody is guaranteed to respond.';

  @override
  String get sosCautionTitle => 'Use with caution';

  @override
  String get sosCautionBody =>
      'SOS is for real emergencies only. You are responsible for your actions, and misuse can get your account suspended.';

  @override
  String get settingsSosTitle => 'Emergency SOS';

  @override
  String get settingsSosSubtitle => 'Alert helpers near you in an emergency';

  @override
  String get sosNoteLabel => 'What\'s happening? (optional)';

  @override
  String get sosHoldLabel => 'Hold to alert nearby helpers';

  @override
  String get sosHoldHint =>
      'Hold for 2 seconds. Helpers within about 2 km get an alert with your location.';

  @override
  String get sosSending => 'Sending your alert…';

  @override
  String get sosErrorRateLimited =>
      'You sent an SOS a moment ago. Please wait a few minutes before sending another.';

  @override
  String get sosErrorDailyLimit =>
      'You\'ve reached the limit of 3 SOS alerts in 24 hours.';

  @override
  String get sosErrorAlreadyActive => 'You already have an active SOS.';

  @override
  String get sosErrorNotSignedIn => 'Please sign in to send an SOS.';

  @override
  String get sosErrorLocation =>
      'We couldn\'t get your location. Turn on location for CivicNet and try again.';

  @override
  String get sosErrorNetwork =>
      'We couldn\'t reach the server. Check your connection and try again.';

  @override
  String get sosActiveTitle => 'Your SOS is active';

  @override
  String get sosAlerting => 'Alerting helpers near you…';

  @override
  String sosAlertedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count helpers nearby were alerted',
      one: '1 helper nearby was alerted',
      zero: 'No helpers nearby have been alerted yet',
    );
    return '$_temp0';
  }

  @override
  String sosMinutesLeft(int minutes) {
    return '$minutes min left';
  }

  @override
  String get sosSeeHelpers => 'See who offered to help';

  @override
  String get sosImSafe => 'I\'m safe';

  @override
  String get sosEndedTitle => 'Your SOS has ended';

  @override
  String get sosEndedBody =>
      'We\'re glad you\'re okay. You can thank the people who helped from your activity.';

  @override
  String get sosDone => 'Done';
}
