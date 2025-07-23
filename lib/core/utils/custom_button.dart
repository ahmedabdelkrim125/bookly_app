import 'package:bookly/core/utils/style.dart';
import 'package:flutter/material.dart';

InkWell customButtone() {
  return InkWell(
    onTap: () {},
    child: Container(
      color: const Color(0xFFF08A6E),
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 17),
      child: const Text('Free preview', style: Style.textStyle16),
    ),
  );
}
