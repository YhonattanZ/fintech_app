import 'package:flutter/material.dart';

Widget buildSaldoCard(double saldo) {
  return Container(
    padding: EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: Color(0xFF1E293B),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5)),
      ],
    ),
    child: Column(
      children: [
        Text(
          "Saldo Disponible",
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
        SizedBox(height: 10),
        Text(
          "\$${saldo.toStringAsFixed(2)}",
          style: TextStyle(
            color: Color(0xFFEAB308),
            fontSize: 42,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}
