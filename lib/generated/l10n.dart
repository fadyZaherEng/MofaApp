// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Mofa`
  String get mova {
    return Intl.message(
      'Mofa',
      name: 'mova',
      desc: '',
      args: [],
    );
  }

  /// `Upload Media`
  String get uploadMedia {
    return Intl.message(
      'Upload Media',
      name: 'uploadMedia',
      desc: '',
      args: [],
    );
  }

  /// `Gallery`
  String get gallery {
    return Intl.message(
      'Gallery',
      name: 'gallery',
      desc: '',
      args: [],
    );
  }

  /// `Camera`
  String get camera {
    return Intl.message(
      'Camera',
      name: 'camera',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get send {
    return Intl.message(
      'Send',
      name: 'send',
      desc: '',
      args: [],
    );
  }

  /// `The server responded with an unexpected error. Please try again later.`
  String get badResponse {
    return Intl.message(
      'The server responded with an unexpected error. Please try again later.',
      name: 'badResponse',
      desc: '',
      args: [],
    );
  }

  /// `Select Date`
  String get selectDate {
    return Intl.message(
      'Select Date',
      name: 'selectDate',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done {
    return Intl.message(
      'Done',
      name: 'done',
      desc: '',
      args: [],
    );
  }

  /// `Try Again`
  String get tryAgain {
    return Intl.message(
      'Try Again',
      name: 'tryAgain',
      desc: '',
      args: [],
    );
  }

  /// `Risks`
  String get risks {
    return Intl.message(
      'Risks',
      name: 'risks',
      desc: '',
      args: [],
    );
  }

  /// `Project`
  String get project {
    return Intl.message(
      'Project',
      name: 'project',
      desc: '',
      args: [],
    );
  }

  /// `Password can't be empty`
  String get passwordCantBeEmpty {
    return Intl.message(
      'Password can\'t be empty',
      name: 'passwordCantBeEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email address`
  String get invalidEmail {
    return Intl.message(
      'Invalid email address',
      name: 'invalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Email can't be empty`
  String get emailCantBeEmpty {
    return Intl.message(
      'Email can\'t be empty',
      name: 'emailCantBeEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Email must be between 6-30 characters before @, and between 3-10 characters after @ and before dot. Example: 4U6b2@example.com`
  String get emailLengthRequirement {
    return Intl.message(
      'Email must be between 6-30 characters before @, and between 3-10 characters after @ and before dot. Example: 4U6b2@example.com',
      name: 'emailLengthRequirement',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email address for example: 4U6b2@example.com`
  String get pleaseEnterAValidEmailAddressForExample {
    return Intl.message(
      'Please enter a valid email address for example: 4U6b2@example.com',
      name: 'pleaseEnterAValidEmailAddressForExample',
      desc: '',
      args: [],
    );
  }

  /// `This field is required`
  String get thisFieldIsRequired {
    return Intl.message(
      'This field is required',
      name: 'thisFieldIsRequired',
      desc: '',
      args: [],
    );
  }

  /// `Forget password for sign in?`
  String get forgetPasswordForSignIn {
    return Intl.message(
      'Forget password for sign in?',
      name: 'forgetPasswordForSignIn',
      desc: '',
      args: [],
    );
  }

  /// `Remember me`
  String get rememberMe {
    return Intl.message(
      'Remember me',
      name: 'rememberMe',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get signIn {
    return Intl.message(
      'Sign In',
      name: 'signIn',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message(
      'Password',
      name: 'password',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get emailAddress {
    return Intl.message(
      'Email Address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to exit Mova app? `
  String get areYouSureYouWantExitMovaApp {
    return Intl.message(
      'Are you sure you want to exit Mova app? ',
      name: 'areYouSureYouWantExitMovaApp',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get yes {
    return Intl.message(
      'Yes',
      name: 'yes',
      desc: '',
      args: [],
    );
  }

  /// `No`
  String get no {
    return Intl.message(
      'No',
      name: 'no',
      desc: '',
      args: [],
    );
  }

  /// `Warning`
  String get warning {
    return Intl.message(
      'Warning',
      name: 'warning',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get ok {
    return Intl.message(
      'OK',
      name: 'ok',
      desc: '',
      args: [],
    );
  }

  /// `Welcome Back`
  String get welcomeBack {
    return Intl.message(
      'Welcome Back',
      name: 'welcomeBack',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message(
      'Home',
      name: 'home',
      desc: '',
      args: [],
    );
  }

  /// `Tasks`
  String get tasks {
    return Intl.message(
      'Tasks',
      name: 'tasks',
      desc: '',
      args: [],
    );
  }

  /// `Projects`
  String get projects {
    return Intl.message(
      'Projects',
      name: 'projects',
      desc: '',
      args: [],
    );
  }

  /// `Pointers`
  String get pointers {
    return Intl.message(
      'Pointers',
      name: 'pointers',
      desc: '',
      args: [],
    );
  }

  /// `Pointers Tools`
  String get pointersTool {
    return Intl.message(
      'Pointers Tools',
      name: 'pointersTool',
      desc: '',
      args: [],
    );
  }

  /// `Strategies`
  String get strategies {
    return Intl.message(
      'Strategies',
      name: 'strategies',
      desc: '',
      args: [],
    );
  }

  /// `Initiatives`
  String get initiatives {
    return Intl.message(
      'Initiatives',
      name: 'initiatives',
      desc: '',
      args: [],
    );
  }

  /// `Accreditations`
  String get accreditations {
    return Intl.message(
      'Accreditations',
      name: 'accreditations',
      desc: '',
      args: [],
    );
  }

  /// `Challenges`
  String get challenges {
    return Intl.message(
      'Challenges',
      name: 'challenges',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message(
      'Logout',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `More`
  String get more {
    return Intl.message(
      'More',
      name: 'more',
      desc: '',
      args: [],
    );
  }

  /// `Sort`
  String get sort {
    return Intl.message(
      'Sort',
      name: 'sort',
      desc: '',
      args: [],
    );
  }

  /// `Ascending`
  String get ascending {
    return Intl.message(
      'Ascending',
      name: 'ascending',
      desc: '',
      args: [],
    );
  }

  /// `Descending`
  String get descending {
    return Intl.message(
      'Descending',
      name: 'descending',
      desc: '',
      args: [],
    );
  }

  /// `Recently Added`
  String get recentlyAdded {
    return Intl.message(
      'Recently Added',
      name: 'recentlyAdded',
      desc: '',
      args: [],
    );
  }

  /// `Oldest`
  String get oldest {
    return Intl.message(
      'Oldest',
      name: 'oldest',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message(
      'Confirm',
      name: 'confirm',
      desc: '',
      args: [],
    );
  }

  /// `Filter`
  String get filter {
    return Intl.message(
      'Filter',
      name: 'filter',
      desc: '',
      args: [],
    );
  }

  /// `Reset`
  String get reset {
    return Intl.message(
      'Reset',
      name: 'reset',
      desc: '',
      args: [],
    );
  }

  /// `Approved`
  String get approved {
    return Intl.message(
      'Approved',
      name: 'approved',
      desc: '',
      args: [],
    );
  }

  /// `Under Review`
  String get under_review {
    return Intl.message(
      'Under Review',
      name: 'under_review',
      desc: '',
      args: [],
    );
  }

  /// `Canceled`
  String get canceled {
    return Intl.message(
      'Canceled',
      name: 'canceled',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get status {
    return Intl.message(
      'Status',
      name: 'status',
      desc: '',
      args: [],
    );
  }

  /// `Department`
  String get department {
    return Intl.message(
      'Department',
      name: 'department',
      desc: '',
      args: [],
    );
  }

  /// `Date`
  String get date {
    return Intl.message(
      'Date',
      name: 'date',
      desc: '',
      args: [],
    );
  }

  /// `From`
  String get from {
    return Intl.message(
      'From',
      name: 'from',
      desc: '',
      args: [],
    );
  }

  /// `To`
  String get to {
    return Intl.message(
      'To',
      name: 'to',
      desc: '',
      args: [],
    );
  }

  /// `Choose Department`
  String get chooseDepartment {
    return Intl.message(
      'Choose Department',
      name: 'chooseDepartment',
      desc: '',
      args: [],
    );
  }

  /// `No internet connection found, check your connection`
  String get noInternetConnectionFoundCheckYourConnection {
    return Intl.message(
      'No internet connection found, check your connection',
      name: 'noInternetConnectionFoundCheckYourConnection',
      desc: '',
      args: [],
    );
  }

  /// `Oops!!`
  String get oops {
    return Intl.message(
      'Oops!!',
      name: 'oops',
      desc: '',
      args: [],
    );
  }

  /// `Welcome,`
  String get greeting {
    return Intl.message(
      'Welcome,',
      name: 'greeting',
      desc: '',
      args: [],
    );
  }

  /// `Summaries`
  String get summaries {
    return Intl.message(
      'Summaries',
      name: 'summaries',
      desc: '',
      args: [],
    );
  }

  /// `Landmarks`
  String get landmarks {
    return Intl.message(
      'Landmarks',
      name: 'landmarks',
      desc: '',
      args: [],
    );
  }

  /// `Details`
  String get details {
    return Intl.message(
      'Details',
      name: 'details',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message(
      'Search',
      name: 'search',
      desc: '',
      args: [],
    );
  }

  /// `No Record Found`
  String get noRecordFound {
    return Intl.message(
      'No Record Found',
      name: 'noRecordFound',
      desc: '',
      args: [],
    );
  }

  /// `Progress`
  String get progressPercentage {
    return Intl.message(
      'Progress',
      name: 'progressPercentage',
      desc: '',
      args: [],
    );
  }

  /// `Start Date`
  String get startDate {
    return Intl.message(
      'Start Date',
      name: 'startDate',
      desc: '',
      args: [],
    );
  }

  /// `End Date`
  String get endDate {
    return Intl.message(
      'End Date',
      name: 'endDate',
      desc: '',
      args: [],
    );
  }

  /// `Information`
  String get information {
    return Intl.message(
      'Information',
      name: 'information',
      desc: '',
      args: [],
    );
  }

  /// `Notes`
  String get notes {
    return Intl.message(
      'Notes',
      name: 'notes',
      desc: '',
      args: [],
    );
  }

  /// `Output`
  String get output {
    return Intl.message(
      'Output',
      name: 'output',
      desc: '',
      args: [],
    );
  }

  /// `Planned`
  String get planned {
    return Intl.message(
      'Planned',
      name: 'planned',
      desc: '',
      args: [],
    );
  }

  /// `Achievements`
  String get achievements {
    return Intl.message(
      'Achievements',
      name: 'achievements',
      desc: '',
      args: [],
    );
  }

  /// `Completion Percentage`
  String get completionPercentage {
    return Intl.message(
      'Completion Percentage',
      name: 'completionPercentage',
      desc: '',
      args: [],
    );
  }

  /// `Attachments`
  String get attachments {
    return Intl.message(
      'Attachments',
      name: 'attachments',
      desc: '',
      args: [],
    );
  }

  /// `End Date Expected`
  String get endDateExpected {
    return Intl.message(
      'End Date Expected',
      name: 'endDateExpected',
      desc: '',
      args: [],
    );
  }

  /// `End Date Real`
  String get endDateReal {
    return Intl.message(
      'End Date Real',
      name: 'endDateReal',
      desc: '',
      args: [],
    );
  }

  /// `Implementation State`
  String get implementationState {
    return Intl.message(
      'Implementation State',
      name: 'implementationState',
      desc: '',
      args: [],
    );
  }

  /// `Number Of Days`
  String get numberOfDays {
    return Intl.message(
      'Number Of Days',
      name: 'numberOfDays',
      desc: '',
      args: [],
    );
  }

  /// `Progress Implementation`
  String get progressImplementation {
    return Intl.message(
      'Progress Implementation',
      name: 'progressImplementation',
      desc: '',
      args: [],
    );
  }

  /// `Weight`
  String get weight {
    return Intl.message(
      'Weight',
      name: 'weight',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message(
      'Address',
      name: 'address',
      desc: '',
      args: [],
    );
  }

  /// `Start Date Basics Line`
  String get startDateBasicsLine {
    return Intl.message(
      'Start Date Basics Line',
      name: 'startDateBasicsLine',
      desc: '',
      args: [],
    );
  }

  /// `Kgm`
  String get kgm {
    return Intl.message(
      'Kgm',
      name: 'kgm',
      desc: '',
      args: [],
    );
  }

  /// `Day`
  String get day {
    return Intl.message(
      'Day',
      name: 'day',
      desc: '',
      args: [],
    );
  }

  /// `Specific Date`
  String get specificDate {
    return Intl.message(
      'Specific Date',
      name: 'specificDate',
      desc: '',
      args: [],
    );
  }

  /// `Risk Status`
  String get riskStatus {
    return Intl.message(
      'Risk Status',
      name: 'riskStatus',
      desc: '',
      args: [],
    );
  }

  /// `Risk Effect`
  String get riskEffect {
    return Intl.message(
      'Risk Effect',
      name: 'riskEffect',
      desc: '',
      args: [],
    );
  }

  /// `Risk Strong`
  String get riskStrong {
    return Intl.message(
      'Risk Strong',
      name: 'riskStrong',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get description {
    return Intl.message(
      'Description',
      name: 'description',
      desc: '',
      args: [],
    );
  }

  /// `Challenge Risk`
  String get challengeRisk {
    return Intl.message(
      'Challenge Risk',
      name: 'challengeRisk',
      desc: '',
      args: [],
    );
  }

  /// `Category`
  String get category {
    return Intl.message(
      'Category',
      name: 'category',
      desc: '',
      args: [],
    );
  }

  /// `Solve Date`
  String get solveDate {
    return Intl.message(
      'Solve Date',
      name: 'solveDate',
      desc: '',
      args: [],
    );
  }

  /// `Suggest Solution`
  String get suggestSolution {
    return Intl.message(
      'Suggest Solution',
      name: 'suggestSolution',
      desc: '',
      args: [],
    );
  }

  /// `Problem Reasons`
  String get problemReasons {
    return Intl.message(
      'Problem Reasons',
      name: 'problemReasons',
      desc: '',
      args: [],
    );
  }

  /// `Close Date`
  String get closeDate {
    return Intl.message(
      'Close Date',
      name: 'closeDate',
      desc: '',
      args: [],
    );
  }

  /// `Creation Date`
  String get creationDate {
    return Intl.message(
      'Creation Date',
      name: 'creationDate',
      desc: '',
      args: [],
    );
  }

  /// `Target`
  String get target {
    return Intl.message(
      'Target',
      name: 'target',
      desc: '',
      args: [],
    );
  }

  /// `My Pointers`
  String get myPointers {
    return Intl.message(
      'My Pointers',
      name: 'myPointers',
      desc: '',
      args: [],
    );
  }

  /// `Project Name`
  String get projectName {
    return Intl.message(
      'Project Name',
      name: 'projectName',
      desc: '',
      args: [],
    );
  }

  /// `Project Status`
  String get projectStatus {
    return Intl.message(
      'Project Status',
      name: 'projectStatus',
      desc: '',
      args: [],
    );
  }

  /// `Task Start Date`
  String get taskStartDate {
    return Intl.message(
      'Task Start Date',
      name: 'taskStartDate',
      desc: '',
      args: [],
    );
  }

  /// `Task End Date`
  String get taskEndDate {
    return Intl.message(
      'Task End Date',
      name: 'taskEndDate',
      desc: '',
      args: [],
    );
  }

  /// `Achievement`
  String get achievement {
    return Intl.message(
      'Achievement',
      name: 'achievement',
      desc: '',
      args: [],
    );
  }

  /// `End Date Basics Line`
  String get endDateBasicsLine {
    return Intl.message(
      'End Date Basics Line',
      name: 'endDateBasicsLine',
      desc: '',
      args: [],
    );
  }

  /// `Severity Of The Challenge`
  String get severityOfTheChallenge {
    return Intl.message(
      'Severity Of The Challenge',
      name: 'severityOfTheChallenge',
      desc: '',
      args: [],
    );
  }

  /// `Workflow Cases`
  String get workflowCases {
    return Intl.message(
      'Workflow Cases',
      name: 'workflowCases',
      desc: '',
      args: [],
    );
  }

  /// `Number Of Goals`
  String get numberOfGoals {
    return Intl.message(
      'Number Of Goals',
      name: 'numberOfGoals',
      desc: '',
      args: [],
    );
  }

  /// `Number Of Initiatives`
  String get numberOfInitiatives {
    return Intl.message(
      'Number Of Initiatives',
      name: 'numberOfInitiatives',
      desc: '',
      args: [],
    );
  }

  /// `Goals`
  String get goals {
    return Intl.message(
      'Goals',
      name: 'goals',
      desc: '',
      args: [],
    );
  }

  /// `Summary`
  String get summary {
    return Intl.message(
      'Summary',
      name: 'summary',
      desc: '',
      args: [],
    );
  }

  /// `Problem Challenge`
  String get problemChallenge {
    return Intl.message(
      'Problem Challenge',
      name: 'problemChallenge',
      desc: '',
      args: [],
    );
  }

  /// `Agreements`
  String get agreements {
    return Intl.message(
      'Agreements',
      name: 'agreements',
      desc: '',
      args: [],
    );
  }

  /// `Accept`
  String get accept {
    return Intl.message(
      'Accept',
      name: 'accept',
      desc: '',
      args: [],
    );
  }

  /// `Decline`
  String get decline {
    return Intl.message(
      'Decline',
      name: 'decline',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message(
      'Settings',
      name: 'settings',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message(
      'Profile',
      name: 'profile',
      desc: '',
      args: [],
    );
  }

  /// `Notifications and Alerts`
  String get notificationsAndAlerts {
    return Intl.message(
      'Notifications and Alerts',
      name: 'notificationsAndAlerts',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get language {
    return Intl.message(
      'Language',
      name: 'language',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Version`
  String get version {
    return Intl.message(
      'Version',
      name: 'version',
      desc: '',
      args: [],
    );
  }

  /// `Delete Account`
  String get deleteAccount {
    return Intl.message(
      'Delete Account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Powered By`
  String get poweredBy {
    return Intl.message(
      'Powered By',
      name: 'poweredBy',
      desc: '',
      args: [],
    );
  }

  /// `Password length must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, and one number and one special character.`
  String get passwordLengthRequirement {
    return Intl.message(
      'Password length must be at least 8 characters long and contain at least one uppercase letter, one lowercase letter, and one number and one special character.',
      name: 'passwordLengthRequirement',
      desc: '',
      args: [],
    );
  }

  /// `At least one lowercase letter`
  String get lowercaseRequirement {
    return Intl.message(
      'At least one lowercase letter',
      name: 'lowercaseRequirement',
      desc: '',
      args: [],
    );
  }

  /// `At least one uppercase letter`
  String get uppercaseRequirement {
    return Intl.message(
      'At least one uppercase letter',
      name: 'uppercaseRequirement',
      desc: '',
      args: [],
    );
  }

  /// `At least one digit`
  String get digitRequirement {
    return Intl.message(
      'At least one digit',
      name: 'digitRequirement',
      desc: '',
      args: [],
    );
  }

  /// `At least one special character (!@#$%^&*_=+-)`
  String get specialCharacterRequirement {
    return Intl.message(
      'At least one special character (!@#\$%^&*_=+-)',
      name: 'specialCharacterRequirement',
      desc: '',
      args: [],
    );
  }

  /// `Sorry, the new password and confirm password do not match.`
  String get sorryTheNewPasswordAndConfirmPasswordDoNotMatch {
    return Intl.message(
      'Sorry, the new password and confirm password do not match.',
      name: 'sorryTheNewPasswordAndConfirmPasswordDoNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Old Password`
  String get oldPassword {
    return Intl.message(
      'Old Password',
      name: 'oldPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `The new password must be different from the previous password`
  String get theNewPasswordMustBeDifferentFromThePreviousPassword {
    return Intl.message(
      'The new password must be different from the previous password',
      name: 'theNewPasswordMustBeDifferentFromThePreviousPassword',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message(
      'Save',
      name: 'save',
      desc: '',
      args: [],
    );
  }

  /// `Arabic`
  String get arabic {
    return Intl.message(
      'Arabic',
      name: 'arabic',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get english {
    return Intl.message(
      'English',
      name: 'english',
      desc: '',
      args: [],
    );
  }

  /// `Choose your preferred language`
  String get ChooseYourPreferredLanguage {
    return Intl.message(
      'Choose your preferred language',
      name: 'ChooseYourPreferredLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continues {
    return Intl.message(
      'Continue',
      name: 'continues',
      desc: '',
      args: [],
    );
  }

  /// `Change Language Successfully`
  String get changeLanguageSuccessfully {
    return Intl.message(
      'Change Language Successfully',
      name: 'changeLanguageSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Deliverables`
  String get deliverables {
    return Intl.message(
      'Deliverables',
      name: 'deliverables',
      desc: '',
      args: [],
    );
  }

  /// `Milestones`
  String get milestones {
    return Intl.message(
      'Milestones',
      name: 'milestones',
      desc: '',
      args: [],
    );
  }

  /// `Current`
  String get currents {
    return Intl.message(
      'Current',
      name: 'currents',
      desc: '',
      args: [],
    );
  }

  /// `Previous`
  String get previous {
    return Intl.message(
      'Previous',
      name: 'previous',
      desc: '',
      args: [],
    );
  }

  /// `Write Comment`
  String get writeComment {
    return Intl.message(
      'Write Comment',
      name: 'writeComment',
      desc: '',
      args: [],
    );
  }

  /// `Comment`
  String get comment {
    return Intl.message(
      'Comment',
      name: 'comment',
      desc: '',
      args: [],
    );
  }

  /// `Task Updates`
  String get taskUpdates {
    return Intl.message(
      'Task Updates',
      name: 'taskUpdates',
      desc: '',
      args: [],
    );
  }

  /// `Select Task Status`
  String get selectTaskStatus {
    return Intl.message(
      'Select Task Status',
      name: 'selectTaskStatus',
      desc: '',
      args: [],
    );
  }

  /// `Select Task Priority`
  String get selectTaskPriority {
    return Intl.message(
      'Select Task Priority',
      name: 'selectTaskPriority',
      desc: '',
      args: [],
    );
  }

  /// `Percent Done`
  String get percentDone {
    return Intl.message(
      'Percent Done',
      name: 'percentDone',
      desc: '',
      args: [],
    );
  }

  /// `Duration`
  String get duration {
    return Intl.message(
      'Duration',
      name: 'duration',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message(
      'Submit',
      name: 'submit',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to logout Mova app? `
  String get areYouSureYouWantLogoutMovaApp {
    return Intl.message(
      'Are you sure you want to logout Mova app? ',
      name: 'areYouSureYouWantLogoutMovaApp',
      desc: '',
      args: [],
    );
  }

  /// `Objectives Count`
  String get objectivesCount {
    return Intl.message(
      'Objectives Count',
      name: 'objectivesCount',
      desc: '',
      args: [],
    );
  }

  /// `Initiatives Count`
  String get initiativesCount {
    return Intl.message(
      'Initiatives Count',
      name: 'initiativesCount',
      desc: '',
      args: [],
    );
  }

  /// `Challenge Owner`
  String get challengeOwner {
    return Intl.message(
      'Challenge Owner',
      name: 'challengeOwner',
      desc: '',
      args: [],
    );
  }

  /// `Old Status`
  String get oldStatus {
    return Intl.message(
      'Old Status',
      name: 'oldStatus',
      desc: '',
      args: [],
    );
  }

  /// `New Status`
  String get newStatus {
    return Intl.message(
      'New Status',
      name: 'newStatus',
      desc: '',
      args: [],
    );
  }

  /// `Created By`
  String get createdBy {
    return Intl.message(
      'Created By',
      name: 'createdBy',
      desc: '',
      args: [],
    );
  }

  /// `Work Flow History`
  String get workFlowHistory {
    return Intl.message(
      'Work Flow History',
      name: 'workFlowHistory',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
