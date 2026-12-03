class ApiEndpoints {
  static const String baseUrl = 'http://www.reddonor.info/rdUsers/webServiceAPI/';

  static const String loginUrl = '${baseUrl}signinDonor.php';
  static const String signUpUrl = '${baseUrl}signupDonor.php';
  static const String verifyOtpUrl = '${baseUrl}signupVerifyCode.php';
  static const String resendOtpUrl = '${baseUrl}ResendVerifyCode.php';
  static const String donorListUrl = '${baseUrl}donorList.php';
  static const String forgotPasswordUrl = '${baseUrl}forgotPswd.php';
  static const String donorListFilterUrl = '${baseUrl}donorListFilter.php';
  static const String donorReviewAddUrl = '${baseUrl}donorReviewAdd.php';
  static const String chatListAllUrl = '${baseUrl}chatListAll.php';
  static const String messagesGetUrl = '${baseUrl}messagesGet.php';
  static const String messagesSendUrl = '${baseUrl}messagesSend.php';
  static const String editDonorProfileUrl = '${baseUrl}editDonorProfile.php';
  static const String changePasswordUrl = '${baseUrl}changePswd.php';
  static const String uploadDonorProfileImgUrl = '${baseUrl}uploadDonorProfileImg.php';
  static const String tokenStoreUrl = '${baseUrl}tokenStore.php';
  static const String signoutDonorUrl = '${baseUrl}signoutDonor.php';
  static const String donorComplaintAddUrl = '${baseUrl}donorComplaintAdd.php';
  static const String donorReviewListUrl = '${baseUrl}donorReviewList.php';
  static const String donorListWdistUrl = '${baseUrl}donorListWdist.php';
}
