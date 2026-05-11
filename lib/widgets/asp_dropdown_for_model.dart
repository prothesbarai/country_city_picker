/*
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import '../model/country_model.dart';

Widget aspDropdownForModel<T>({required List<T> items, required T? selectedItem, required String hintText, required String searchHintText, required String emptyText, required Icon prefixIcon, required String helperText, required Icon helperIcon, required bool showErrorBorder, required bool isRequired, required String errorText,required Function(T?) onChanged,}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      /// >>> ================= DROPDOWN =======================================
      DropdownSearch<T>(
        items: (filter, infiniteScrollProps) async => items,
        selectedItem: selectedItem,
        compareFn: (item1, item2) {
          if (item1 == null || item2 == null) return false;
          // >>>> If Model
          if (item1 is CountryModel && item2 is CountryModel) {
            return item1.country == item2.country;
          }
          // >>> If String
          return item1 == item2;
        },

        itemAsString: (item) {
          if (item is CountryModel) {return item.country;}
          return item.toString();
        },

        autoValidateMode: AutovalidateMode.onUserInteraction,
        popupProps: PopupProps.menu(
          showSearchBox: true,
          searchFieldProps: TextFieldProps(
            decoration: InputDecoration(
              hintText: searchHintText,
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(35),),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(35), borderSide: BorderSide(color: Colors.grey.shade300),),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(35), borderSide: const BorderSide(color: Colors.blue, width: 1.5,),),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10,),
              prefixIcon: const Icon(Icons.search),
            ),
          ),
          emptyBuilder: (context, searchEntry) {
            return Center(child: Padding(padding: const EdgeInsets.all(20), child: Text(emptyText),),);
          },
        ),
        decoratorProps: DropDownDecoratorProps(
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: prefixIcon,
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.3),
            contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 18,),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(35), borderSide: BorderSide(color: showErrorBorder ? Colors.red : Colors.grey,),),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(35), borderSide: const BorderSide(color: Colors.blue),),
            errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(35), borderSide: const BorderSide(color: Colors.red, width: 1.5,),),
            focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(35), borderSide: const BorderSide(color: Colors.red, width: 1.5,),),
          ),
        ),
        validator: (value) {
          if (isRequired && value == null) {return errorText;}
          return null;
        },
        onSelected: onChanged,
      ),
      /// <<< ================= DROPDOWN =======================================

      /// >>>> ================= HELPER TEXT ===================================
      if (!showErrorBorder && selectedItem != null)...[
        const SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: Row(
            children: [
              helperIcon,
              const SizedBox(width: 5),
              Text(helperText, style: const TextStyle(color: Colors.grey),),
            ],
          ),
        ),
      ],
      /// <<<< ================= HELPER TEXT ===================================
    ],
  );
}*/
