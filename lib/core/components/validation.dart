class MyValidator {
  String? full_name_validator(String? nameinput) {
    if (nameinput == null || nameinput.isEmpty) {
      return "Name is required";
    }
    if (((nameinput.length) > 5) &&
        (nameinput.startsWith(RegExp(r'^[a-zA-Z]')))) {
      return null;
    }
    return "invalid Name try another";
  }

  String? email_validator(String? emailinput) {
    if (emailinput == null || emailinput.isEmpty) {
      return "Email is required";
    }
    if (!(emailinput.contains('@')) || !(emailinput.contains(".com"))) {
      return "invalid email syntax check '@' and '.com'";
    }
    return null;
  }

  String? pass_validator(String? passinput) {
    if (passinput == null || passinput.isEmpty) {
      return "Password is required";
    }
    if (passinput.length < 6) {
      return "very small password";
    }
    return null;
  }

  String? confirm_validator(String? confirmpassinput, String? passw) {
    if (confirmpassinput == null || confirmpassinput.isEmpty) {
      return "Confirm password is required";
    }
    if (confirmpassinput != passw) {
      return "Password not match";
    }
    return null;
  }
}