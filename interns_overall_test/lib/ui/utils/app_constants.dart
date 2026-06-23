import 'dart:developer';

class AppConstants {
  AppConstants._();

  static const String accept = 'Accept';
  static const String headerAccept = 'application/json';
  static const String contentType = 'content-type';
  static const String headerContentType = 'application/json';
  static const String xAuthToken = 'X-Auth-Token';
  static const String strUserBox = 'userBox';
  static const String strNoTripsFound = "No trips found";
  static const String strOk = 'Ok';
  static const String strRetry = 'Retry';
  static const String strTrips= "Trips";
  static const String strTripName= "Trip Name : ";
  static const String strMallName= "Mall Name: ";
  static const String strNA= "N/A";
  static const String strDate="Date: ";
  static const String strSearchDisabled="Search disabled ";
  static const String strSearchTrips="Search trips...";
  static const String strDateFormat='dd MMM yyyy';

  static void showLog(String message) {
    log(message, name: 'Field Go');
  }


  //validation for mobile
  String? validateMobile(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a mobile number';
    }
    String pattern = r'^\d{10}$';
    RegExp regExp = RegExp(pattern);
    if (!regExp.hasMatch(value)) {
      return 'Please enter a valid 10-digit mobile number';
    }

    return null;
  }


  //Validation for email

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }


  //validation for password
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    RegExp regex = RegExp(
      r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$',
    );

    if (!regex.hasMatch(value)) {
      return 'Password must contain uppercase, lowercase, digit, and special character';
    }
    return null;
  }

  //validation for null
  String? validateNotNull(String? value) {
    if (value == null || value.isEmpty) return 'Field is required';
    return null;
  }
}



















































































