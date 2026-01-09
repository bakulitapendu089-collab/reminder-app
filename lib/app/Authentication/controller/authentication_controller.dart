import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../routes/routes.dart';

class AuthenticationController extends GetxController{
  final FirebaseAuth _auth = FirebaseAuth.instance;
  RxBool isLoggedIn = false.obs;

  void setLoggedIn() => isLoggedIn.value = true;
  void setLoggedOut() {
    isLoggedIn.value = false;
    _auth.signOut();
  }

  bool get checkLoginStatus => _auth.currentUser != null;


  //Login
  TextEditingController phoneControllerLogin = TextEditingController();
  TextEditingController emailControllerLogin = TextEditingController();
  TextEditingController passwordControllerLogin = TextEditingController();

  //Registration
  TextEditingController phoneControllerRegistration = TextEditingController();
  TextEditingController emailControllerRegistration = TextEditingController();
  TextEditingController passwordControllerRegistration = TextEditingController();
  TextEditingController confirmPasswordControllerRegistration = TextEditingController();
  TextEditingController fullNameControllerRegistration = TextEditingController();

  //Forgot Password
  TextEditingController phoneControllerForgotPassword = TextEditingController();
  TextEditingController emailControllerForgotPassword = TextEditingController();
  TextEditingController passwordControllerForgotPassword = TextEditingController();
  TextEditingController newPasswordControllerForgotPassword = TextEditingController();



  //Boolean
  RxBool isLoginViaMobileNo = true.obs;
  RxBool isLoginViaMobileNoForgotPassword = true.obs;
  RxBool isPasswordHidden = true.obs;
  RxBool isPasswordHiddenForGotPassword = true.obs;
  RxBool isPasswordHiddenRegistration = true.obs;
  RxBool isLoadingLogin = false.obs;
  RxBool isLoadingRegistration = false.obs;
  RxBool isLoadingForgotPassword= false.obs;
  RxBool confirmPasswordError = false.obs;
  RxBool isLogoutButtonPressed = false.obs;


  //Methods
  void checkPasswordMatch(String value) {
    print(passwordControllerForgotPassword.text);
    if (value != passwordControllerForgotPassword.text) {
      confirmPasswordError.value = true;

      print("1:${value}");
    } else {
      confirmPasswordError.value = false;
      print("2:${value}");
    }
  }

  Future<void> registerUser() async {
    try {
      isLoadingRegistration.value = true;

      // Grab inputs
      final email = emailControllerRegistration.text.trim();
      final password = passwordControllerRegistration.text.trim();
      final fullName = fullNameControllerRegistration.text.trim();
      final phone = phoneControllerRegistration.text.trim();

      print("Email: $email");
      print("Password: $password");

      // 1️⃣ Create user in Firebase Auth (auto login happens here)
      UserCredential userCredential =
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;
      print("UID: $uid");
      print("Full Name: $fullName");
      print("Phone: $phone");

      // 2️⃣ Update Firebase Auth profile
      await userCredential.user!.updateDisplayName(fullName);

      // 3️⃣ Save extra user data in Firestore
      await FirebaseFirestore.instance.collection("users").doc(uid).set({
        "uid": uid,
        "name": fullName,
        "email": email,
        "phone": phone,
        "createdAt": FieldValue.serverTimestamp(),
      });

      // 4️⃣ 🔐 Logout immediately to prevent auto-login
      await _auth.signOut();
      Get.find<AuthenticationController>().setLoggedOut();

      // 5️⃣ Notify user & redirect to login
      Get.snackbar("Success", "Registration successful. Please login.");
      Get.offAndToNamed(Routes.LOGIN);

    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Registration failed");
    } catch (e) {
      print("Firestore Error: $e");
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoadingRegistration.value = false;
    }
  }


  Future<void> loginUser() async {
    try {
      isLoadingLogin.value = true;

      String password = passwordControllerLogin.text.trim();
      print("Entered Password: $password");
      UserCredential userCredential;

      String email;

      if (isLoginViaMobileNo.value) {
        print("Login Via Mobile");
        String phone = phoneControllerLogin.text.trim();
        print("Phone: $phone");

        final query = await FirebaseFirestore.instance
            .collection("users")
            .where("phone", isEqualTo: phone)
            .limit(1)
            .get();

        if (query.docs.isEmpty) {
          Get.snackbar("Error", "No user found with this phone number");
          return;
        }

        email = query.docs.first["email"];
      } else {
        print("Login Via Email");
        email = emailControllerLogin.text.trim();
        print("Email: $email");
      }

      // ✅ Sign in with Firebase Auth
      userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // ✅ Manual login state
      Get.find<AuthenticationController>().setLoggedIn();

      Get.snackbar("Success", "Login successful");
      Get.offAllNamed(Routes.HOME);

    } on FirebaseAuthException catch (e) {
      print("FirebaseAuth Error: ${e.message}");
      Get.snackbar("Login Failed", e.message ?? "Invalid credentials");
    } catch (e) {
      print("Error: $e");
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadingLogin.value = false;
    }
  }


  Future<void> logoutUser() async {
    try {
      await _auth.signOut();     // Firebase logout
      setLoggedOut();            // Manual state update
      Get.offAllNamed(Routes.LOGIN); // Redirect to login
      Get.snackbar("Success", "Logged out successfully");
    } catch (e) {
      Get.snackbar("Error", "Logout failed");
      print("Logout Error: $e");
    }
  }

  Future<void> forgotPassword() async {
    try {
      isLoadingForgotPassword.value = true;

      final auth = FirebaseAuth.instance;
      String email = '';

      // 1️⃣ Determine if user entered phone or email
      if (isLoginViaMobileNoForgotPassword.value) {
        final phone = phoneControllerForgotPassword.text.trim();

        // Lookup email in Firestore
        final query = await FirebaseFirestore.instance
            .collection("users")
            .where("phone", isEqualTo: phone)
            .limit(1)
            .get();

        if (query.docs.isEmpty) {
          Get.snackbar("Error", "No user found with this phone number");
          return;
        }

        email = query.docs.first["email"];
      } else {
        email = emailControllerForgotPassword.text.trim();
      }

      // 2️⃣ Re-authenticate with old password
      UserCredential userCredential = await auth.signInWithEmailAndPassword(
        email: email,
        password: passwordControllerForgotPassword.text.trim(),
      );

      // 3️⃣ Update password
      await userCredential.user!
          .updatePassword(newPasswordControllerForgotPassword.text.trim());

      // 4️⃣ 🔐 Sign out immediately to prevent auto-login
      await auth.signOut();
      Get.find<AuthenticationController>().setLoggedOut();

      // 5️⃣ Notify user & redirect to login
      Get.snackbar("Success", "Password updated successfully");
      Get.offAllNamed(Routes.LOGIN);

    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Failed to reset password");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadingForgotPassword.value = false;
    }
  }




}