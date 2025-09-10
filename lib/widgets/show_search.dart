import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

class SlideSearchBar extends StatefulWidget {
  final bool show;
  final TextEditingController controller;
  final VoidCallback onClose;
  final void Function(String country)? onCountrySelected;

  const SlideSearchBar({
    super.key,
    required this.show,
    required this.controller,
    required this.onClose,
    required this.onCountrySelected,
  });

  @override
  State<SlideSearchBar> createState() => _SlideSearchBarState();
}

class _SlideSearchBarState extends State<SlideSearchBar> {
  String? selectedCountry;
  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      top: widget.show ? 0 : -80,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 80,
        color: Colors.transparent,
        alignment: Alignment.center,
        child: GestureDetector(
          onTap: () {
            showCountryPicker(
              context: context,
              showPhoneCode: false,
              onSelect: (Country country) {
                final selected = country.name.replaceAll('  ', ' ');
                setState(() {
                  selectedCountry = country.name.toLowerCase();
                });
                if (widget.onCountrySelected != null) {
                  widget.onCountrySelected!(selected);
                }

                if (widget.onCountrySelected != null) {
                  widget.onCountrySelected!(selected);
                }

                widget.onClose();
              },
              countryListTheme: CountryListThemeData(
                borderRadius: BorderRadius.circular(30),

                // ignore: deprecated_member_use
                backgroundColor: Colors.white.withOpacity(0.99),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.shade600,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],

              color: const Color.fromARGB(255, 255, 255, 255),
              borderRadius: BorderRadius.circular(12), // ✅ انحناء
              border: Border.all(
                color: const Color.fromARGB(255, 123, 178, 233),
              ), // ✅ إطار خفيف
            ),
            child: Row(
              children: [
                const Icon(Icons.public, color: Colors.blue),
                const SizedBox(width: 10),
                Text(
                  selectedCountry ?? "اختر الدولة",
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
