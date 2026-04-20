import 'package:flutter/material.dart';

class UserModel {
  String name;
  String title;
  String company;
  String phone;
  String email;
  String website;
  String address;

  UserModel({
    this.name = '',
    this.title = '',
    this.company = '',
    this.phone = '',
    this.email = '',
    this.website = '',
    this.address = '',
  });

  bool get isEmpty => name.trim().isEmpty;

  UserModel copyWith({
    String? name,
    String? title,
    String? company,
    String? phone,
    String? email,
    String? website,
    String? address,
  }) {
    return UserModel(
      name: name ?? this.name,
      title: title ?? this.title,
      company: company ?? this.company,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      website: website ?? this.website,
      address: address ?? this.address,
    );
  }

  String toVCard() {
    return [
      'BEGIN:VCARD',
      'VERSION:3.0',
      'FN:$name',
      if (company.isNotEmpty) 'ORG:$company',
      if (title.isNotEmpty) 'TITLE:$title',
      if (phone.isNotEmpty) 'TEL:$phone',
      if (email.isNotEmpty) 'EMAIL:$email',
      if (website.isNotEmpty) 'URL:$website',
      if (address.isNotEmpty) 'ADR:;;$address;;;;',
      'END:VCARD',
    ].join('\n');
  }
}

class ThemeSettings {
  Color cardColor;
  Color textColor;
  Color accentColor;
  String fontFamily; // 'Modern' | 'Classic' | 'Bold' | 'Elegant'
  String templateType; // 'Modern' | 'Corporate' | 'Creative' | 'Dark Pro' | 'Elegant'
  bool isGradient;

  ThemeSettings({
    Color? cardColor,
    Color? textColor,
    Color? accentColor,
    this.fontFamily = 'Modern',
    this.templateType = 'Modern',
    this.isGradient = false,
  })  : cardColor = cardColor ?? const Color(0xFF1A1040),
        textColor = textColor ?? Colors.white,
        accentColor = accentColor ?? const Color(0xFF7C3AED);

  ThemeSettings copyWith({
    Color? cardColor,
    Color? textColor,
    Color? accentColor,
    String? fontFamily,
    String? templateType,
    bool? isGradient,
  }) {
    return ThemeSettings(
      cardColor: cardColor ?? this.cardColor,
      textColor: textColor ?? this.textColor,
      accentColor: accentColor ?? this.accentColor,
      fontFamily: fontFamily ?? this.fontFamily,
      templateType: templateType ?? this.templateType,
      isGradient: isGradient ?? this.isGradient,
    );
  }

  /// Map fontFamily name to a concrete TextStyle override
  TextStyle nameStyle() {
    switch (fontFamily) {
      case 'Classic':
        return const TextStyle(
            fontFamily: 'Georgia', fontStyle: FontStyle.italic);
      case 'Bold':
        return const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5);
      case 'Elegant':
        return const TextStyle(letterSpacing: 3.0, fontWeight: FontWeight.w300);
      case 'Modern':
      default:
        return const TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.5);
    }
  }
}
