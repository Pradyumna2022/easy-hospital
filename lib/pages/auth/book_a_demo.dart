import 'package:country_code_picker/country_code_picker.dart';
import 'package:easy_hospital/widgets/my_animated_background.dart';
import 'package:easy_hospital/widgets/my_text_field.dart';
import 'package:flutter/material.dart';

class BookADemo extends StatefulWidget {
  const BookADemo({super.key});

  @override
  State<BookADemo> createState() => _BookADemoState();
}

class _BookADemoState extends State<BookADemo> {
  // Form Key
  final formKey = GlobalKey<FormState>();

  // Controllers for all fields
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final hospitalNameController = TextEditingController();
  final staffController = TextEditingController();
  final websiteController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final countryController = TextEditingController();
  final messageController = TextEditingController();

  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    // Add listeners to enable/disable button based on required fields
    nameController.addListener(validateFields);
    emailController.addListener(validateFields);
    phoneController.addListener(validateFields);
  }

  void validateFields() {
    // Basic validation to enable the submit button
    bool isValid = nameController.text.trim().isNotEmpty &&
        emailController.text.contains("@") &&
        phoneController.text.trim().isNotEmpty;

    setState(() {
      isButtonEnabled = isValid;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    hospitalNameController.dispose();
    staffController.dispose();
    websiteController.dispose();
    cityController.dispose();
    stateController.dispose();
    countryController.dispose();
    messageController.dispose();
    super.dispose();
  }

  // Helper widget to build the "Label*" text
  Widget _buildLabel(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: RichText(
        text: TextSpan(
          text: title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500, // Matched your login text weight
            color: Color(0xFF344054), // From your login page
          ),
          children: const [
            TextSpan(
              text: "*",
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to wrap Label + TextField for cleaner code
  Widget _buildFieldColumn({
    required String label,
    required TextEditingController controller,
    required String hintText,
    IconData? icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        MyTextField(
          controller: controller,
          hintText: hintText,
          prefixIcon: icon!,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return "Required field";
            }
            return null;
          },
        ),
        const SizedBox(height: 16), // Spacing between fields
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MyAnimatedBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20), // Matched login padding
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),

                    /// HEADER LOGO & TEXT
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/img/logo.png", height: 50, width: 50),
                        const SizedBox(width: 10),
                        const Text(
                          "EasyHospital",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w500, // Matched login title style
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    /// TITLE
                    const Text(
                      "Book A Demo",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF344054),
                      ),
                    ),

                    const SizedBox(height: 32),

                    /// FORM FIELDS (Stacked vertically for mobile)
                    _buildFieldColumn(label: "Full Name", controller: nameController, hintText: "Full name", icon: Icons.person_outline),
                    _buildFieldColumn(label: "Email", controller: emailController, hintText: "you@company.com", icon: Icons.mail_outline),
                    //_buildFieldColumn(label: "Phone Number", controller: phoneController, hintText: "+91 98345 77831", icon: Icons.phone_outlined),
                    _buildLabel("Phone Number"),

                    TextFormField(

                      controller: phoneController,

                      keyboardType: TextInputType.phone,

                      decoration: InputDecoration(

                        hintText: "98345 77831",

                        filled: true,

                        fillColor: Colors.white,

                        prefixIcon: CountryCodePicker(

                          initialSelection: 'IN',

                          favorite: const ['+91', 'IN'],

                          showCountryOnly: false,

                          showOnlyCountryWhenClosed: false,

                          alignLeft: false,

                          textStyle: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                          ),
                        ),

                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(12),

                          borderSide: const BorderSide(
                            color: Color(0xFFD0D5DD),
                          ),
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(12),

                          borderSide: const BorderSide(
                            color: Color(0xFFD0D5DD),
                          ),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(12),

                          borderSide: const BorderSide(
                            color: Color(0xff105D5E),
                          ),
                        ),
                      ),

                      validator: (value) {

                        if (value == null ||
                            value.trim().isEmpty) {

                          return "Enter phone number";
                        }

                        return null;
                      },
                    ),


                    _buildFieldColumn(label: "Hospital Name", controller: hospitalNameController, hintText: "Hospital name", icon: Icons.local_hospital_outlined),
                    _buildFieldColumn(label: "Hospital Staff", controller: staffController, hintText: "Enter staff quantity", icon: Icons.people_outline),
                    _buildFieldColumn(label: "Website URL", controller: websiteController, hintText: "http:// www.hospitalname.com", icon: Icons.language),

                    _buildFieldColumn(label: "City", controller: cityController, hintText: "Enter your city", icon: Icons.location_city_outlined),
                    _buildFieldColumn(label: "State", controller: stateController, hintText: "Enter your state", icon: Icons.map_outlined),
                    _buildFieldColumn(label: "Country", controller: countryController, hintText: "Enter your country", icon: Icons.public),

                    /// MESSAGE BOX
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("Message"),
                        TextFormField(
                          controller: messageController,
                          maxLines: 5, // Creates the large text box
                          decoration: InputDecoration(
                            hintText: "Drop your message here...",
                            hintStyle: const TextStyle(color: Colors.black38, fontSize: 14),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.all(16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Color(0xff105D5E)),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    /// SUBMIT BUTTON (Full width for mobile)
                    SizedBox(
                      width: double.infinity, // Stretches to fill width like Login
                      height: 55,
                      child: ElevatedButton(
                        onPressed: isButtonEnabled
                            ? () {
                          if (formKey.currentState!.validate()) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Demo Requested Successfully")),
                            );
                          }
                        }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isButtonEnabled
                              ? const Color(0xff105D5E) // Active Color
                              : const Color(0xffD0D5DD), // Inactive Color
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Submit",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}