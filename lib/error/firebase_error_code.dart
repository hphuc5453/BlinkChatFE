enum FirebaseErrorCode {
  weakPassword("weak-password"),
  emailExist("email-already-in-use");

  final String value;
  const FirebaseErrorCode(this.value);
}