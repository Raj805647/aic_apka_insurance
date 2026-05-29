import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_theme.dart';
// import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:get/get.dart';

SizedBox spaceHeight(double height) {
  return SizedBox(height: height.h);
}

SizedBox spaceWidth(double width) {
  return SizedBox(width: width.w);
}

Widget customTextField({
  required String label,
  required String hintText,
  bool isReadOnly = false,
  IconData? icon,
  TextEditingController? controller,
  TextInputType keyboardType = TextInputType.text,
  VoidCallback? onTap,
  Function(String)? onChanged,
  int? maxLines = 1,
  int? maxLength,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1E2A5A),
        ),
      ),

     spaceHeight(8),
      TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        readOnly: isReadOnly,
        onTap: onTap,
        onChanged: onChanged,
        maxLines: maxLines,
        maxLength: maxLength,
        onTapOutside: (_) =>
            FocusScope.of(Get.context!).unfocus(),
        decoration: InputDecoration(
          hintText: hintText,
          counterText: "",
          hintStyle: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 14,
          ),

          prefixIcon: icon != null
              ? Icon(icon, color: Colors.grey.shade500)
              : null,

          filled: true,
          fillColor: Colors.white,

          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 16,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: Colors.grey.shade300,
              width: 1,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFF10B759), // Green focus color
              width: 1.5,
            ),
          ),

          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Colors.red,
            ),
          ),

          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Colors.red,
            ),
          ),
        ),
      ),
    ],
  );
}

LinearGradient customLinearColor() {
  return LinearGradient(
    colors: [Color(0xFF2962FF), Color(0xFF00C853)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

Widget customButton({required String buttonName, required VoidCallback onTap, Color? color, Color? textColor}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: color ?? Colors.green,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: Text(
          buttonName,
          style: TextStyle(
            color: textColor ?? Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ),
  );
}

Widget customDropdown({
  required String? value,
  required String label,
  required List<String> items,
  required ValueChanged<String?> onChanged,
  String hintText = "Select Option",
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      /// 🔹 Label
      Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1E2A5A),
        ),
      ),

      spaceHeight(8),

      /// 🔹 Dropdown Container
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            isExpanded: true,
            value: items.contains(value) ? value : null,
            hint: Text(
              hintText,
              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 14,
              ),
            ),
            icon: const Icon(
              Icons.keyboard_arrow_down,
              color: Colors.grey,
            ),
            borderRadius: BorderRadius.circular(14),
            dropdownColor: Colors.white,
            style: const TextStyle(
              color: Color(0xFF1E2A5A),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            items: items
                .map(
                  (item) => DropdownMenuItem<String>(
                value: item,
                child: Text(item),
              ),
            )
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    ],
  );
}

AppBar customAppbar({required bool isLeadingHide  , required String titleName}) {
  return AppBar(
    automaticallyImplyLeading: isLeadingHide,
    elevation: 0,
    iconTheme: IconThemeData(
      color: Colors.white,
    ),
    centerTitle: true,
    flexibleSpace: Container(
      decoration: BoxDecoration(gradient: customLinearColor()),
    ),
    title:Text(
      titleName,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        letterSpacing: 0.5,
      ),
    ),
  );
}
