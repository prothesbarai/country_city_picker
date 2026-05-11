import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import '../model/country_model.dart';

Widget aspDropdownForModelWithLeadingFlag<T>({required List<T> items, required T? selectedItem, required String hintText, required String searchHintText, required String emptyText, required Icon prefixIcon, required String helperText, required Icon helperIcon, required bool showErrorBorder, required bool isRequired, required String errorText,required Function(T?) onChanged,}) {
  String getFlag(String code) => "https://flagcdn.com/w40/${code.toLowerCase()}.png";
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

        // >>>> When Select And Show Box For Flag ==============================
        dropdownBuilder: (context, selectedItem) {
          if (selectedItem == null) {return Text("");}
          if (selectedItem is CountryModel) {
            return Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                ClipRRect(borderRadius: BorderRadius.circular(4), child: CachedNetworkImage(imageUrl: getFlag(selectedItem.iso2), width: 22, height: 16, fit: BoxFit.cover,),),
                const SizedBox(width: 8),
                Expanded(child: Text(selectedItem.country, overflow: TextOverflow.ellipsis,),),
              ],
            );
          }
          return Text(selectedItem.toString());
        },
        // <<<< When Select And Show Box For Flag ==============================


        autoValidateMode: AutovalidateMode.onUserInteraction,
        popupProps: PopupProps.menu(
          showSearchBox: true,
          // >>> For Flag Set Every Items Pre Positions ========================
          itemBuilder: (context, item, isDisabled, isSelected) {
            if (item is CountryModel) {
              return ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: CachedNetworkImage(
                    imageUrl: getFlag(item.iso2),
                    width: 30,
                    height: 20,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(item.country),
              );
            }
            return ListTile(
              leading: const Icon(Icons.location_city),
              title: Text(item.toString()),
            );
          },
          // <<< For Flag Set Every Items Pre Positions ========================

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
}