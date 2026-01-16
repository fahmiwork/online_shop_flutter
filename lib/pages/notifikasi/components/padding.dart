import 'package:flutter/material.dart';

PreferredSizeWidget customAppBar({
  required String title,
  required bool isSearching,
  required VoidCallback onSearchTap,
  required VoidCallback onClearSearchText,
  required VoidCallback onExitSearch,
  required TextEditingController controller,
  required Function(String) onChanged,
}) {
  return AppBar(
    flexibleSpace: Container(
      decoration: const BoxDecoration(
          gradient: LinearGradient(
              colors: [Colors.greenAccent, Color.fromARGB(255, 4, 31, 90)])),
    ),
    iconTheme: const IconThemeData(color: Colors.white),
    title: isSearching
        ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: SizedBox(
              height: 42,
              child: TextField(
                controller: controller,
                autofocus: true,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  hintText: 'Cari notifikasi...',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  suffixIcon: controller.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: onClearSearchText, //
                        )
                      : null,
                ),
                onChanged: onChanged,
              ),
            ),
          )
        : Text(
            title,
            style: const TextStyle(color: Colors.white),
          ),
    actions: [
      isSearching
          ? IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: onExitSearch,
            )
          : IconButton(
              icon: const Icon(Icons.search, color: Colors.white),
              onPressed: onSearchTap,
            ),
    ],
  );
}
