import 'dart:convert';
import 'package:country_city_picker/config/route_config.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../model/country_model.dart';
import '../utils/app_colors.dart';
import '../widgets/asp_drop_down_for_model_with_leading_flag.dart';

class CountryCityPage extends StatefulWidget {
  const CountryCityPage({super.key});

  @override
  State<CountryCityPage> createState() => _CountryCityPageState();
}

class _CountryCityPageState extends State<CountryCityPage> {

  // >>> When Without Model ====================================================
  /*List<String> countries = [];
  List<String> cities = [];
  Map<String, List<String>> countryCityMap = {};
  String? selectedCountry;
  String? selectedCity;*/
  // <<< When Without Model ====================================================


  /// >>> When Use Model Then We Initialized Its ===============================
  List<CountryModel> countries = [];
  List<String> cities = [];
  CountryModel? selectedCountry;
  String? selectedCity;
  /// <<< When Use Model Then We Initialized Its ===============================


  bool isLoading = true;
  bool isShowUI = false;


  bool dropDownBorderColor = false;
  Icon countryHelperIcon = Icon(Icons.location_on_rounded,color: AppColors.appInputFieldUnActiveColor, size: 15,);
  String countryHelperText = "Select Country";

  Icon cityHelperIcon = Icon(Icons.location_city,color: AppColors.appInputFieldUnActiveColor, size: 15,);
  String cityHelperText = "Select City";

  final _formKey = GlobalKey<FormState>();


  @override
  void initState() {
    super.initState();
    fetchCountriesAndCities();
  }


  /// >>> Fetch Countries & Cities =============================================
  Future<void> fetchCountriesAndCities() async {
    try {
      final response = await http.get(Uri.parse(RouteConfig.countryCityFindAPI),);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List countryData = data['data'];

        // >>> When Without Model ==============================================
        /*for (var item in countryData) {
          final countryName = item['country'].toString();
          final List cityList = item['cities'];
          countryCityMap[countryName] = cityList.map<String>((e) => e.toString()).toList();
        }
        countries = countryCityMap.keys.toList();
        countries.sort();*/
        // <<< When Without Model ==============================================


        /// >>> When Use Model Then We Initialized Its =========================
        countries = countryData.map((e) => CountryModel.fromJson(e)).toList();
        countries.sort((a, b) => a.country.compareTo(b.country));
        /// <<< When Use Model Then We Initialized Its =========================


        if(!mounted) return;
        setState(() {});
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    if(!mounted) return;
    setState(() {isLoading = false;});
  }
  /// <<< Fetch Countries & Cities =============================================




  // >>> When Without Model Load Cities ========================================
  /*void loadCities(String country) {
    cities = countryCityMap[country] ?? [];
    cities.sort();
    selectedCity = null;
    setState(() {});
  }*/
  // <<< When Without Model Load Cities ========================================



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Country & City'),),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: isLoading ? const Center(child: CircularProgressIndicator(),) :
        Form(
          key: _formKey,
          child:SingleChildScrollView(
            child: Column(
              children: [
            
                // >>>> Country Dropdown =======================================
                aspDropdownForModelWithLeadingFlag<CountryModel>( // >>> When Model Then <ModelName> OtherWise <String>
                  items: countries,
                  selectedItem: selectedCountry,
                  hintText: countryHelperText,
                  searchHintText: "Search Country",
                  emptyText: "No Country Found",
                  prefixIcon: const Icon(Icons.location_on_rounded),
                  helperText: countryHelperText,
                  helperIcon: countryHelperIcon,
                  showErrorBorder: selectedCountry == null && dropDownBorderColor,
                  isRequired: true,
                  errorText: "Field is empty",
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedCountry = value;
                        // >>> When We Use Model Add This Line
                        selectedCity = null;
                        cities = value.cities;
                        // <<< When We Use Model Add This Line
                        countryHelperText = "Valid Country";
                        countryHelperIcon = const Icon(Icons.verified, color: Colors.green, size: 15);
                        dropDownBorderColor = false;
                      });
                      /*loadCities(value);*/ // >>> When We Use <String>
                    }
                  },
                ),
                // <<<< Country Dropdown =======================================
            
                const SizedBox(height: 20),
            
                // >>>> City Dropdown ==========================================
                if (selectedCountry != null)...[
                  aspDropdownForModelWithLeadingFlag<String>(
                    items: cities,
                    selectedItem: selectedCity,
                    hintText: cityHelperText,
                    searchHintText: "Search City",
                    emptyText: "No City Found",
                    prefixIcon: const Icon(Icons.location_city_outlined),
                    helperText: cityHelperText,
                    helperIcon: cityHelperIcon,
                    showErrorBorder: selectedCity == null && dropDownBorderColor,
                    isRequired: true,
                    errorText: "Field is empty",
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedCity = value;
                          cityHelperText = "Valid City";
                          cityHelperIcon = const Icon(Icons.verified, color: Colors.green, size: 15,);
                          dropDownBorderColor = false;
                        });
                      }
                    },
                  ),
                ],
                // <<<< City Dropdown ==========================================
            
            
                const SizedBox(height: 30),
            
                // >>> Selected Result Display =================================
                if(isShowUI && selectedCountry != null && selectedCity != null)...[
                  Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
            
                          // >>> Title =========================================
                          const Text("Selected Info", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,),),
                          const SizedBox(height: 15),
                          // <<< Title =========================================
            
            
                          // >>> Total Country Count ===========================
                          Text("Total Countries: ${countries.length}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600,),),
                          const SizedBox(height: 10),
                          // <<< Total Country Count ===========================
            
            
                          // >>> Selected Country ==============================
                          Text("Country: ${selectedCountry?.country}", style: const TextStyle(fontSize: 16),),
                          const SizedBox(height: 5),
                          // <<< Selected Country ==============================
            
            
                          // >>> Total City Count Under Selected Country =======
                          Text("Total Cities: ${cities.length}", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500,),),
                          const SizedBox(height: 10),
                          // <<< Total City Count Under Selected Country =======
            
            
                          // >>> Selected City =================================
                          Text("City: ${selectedCity ?? 'Not selected'}", style: const TextStyle(fontSize: 16),),
                          // <<< Selected City =================================
            
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
                // <<< Selected Result Display =================================
            
            
            
                /// >>> Submit Button Start Here ===============================
                ElevatedButton(
                    onPressed: isLoading? null :() async{
                      FocusScope.of(context).unfocus();
                      if(_formKey.currentState!.validate()){
                        if(selectedCountry != null && selectedCity != null){
                          setState(() {isShowUI = true;});
                        }else if(selectedCountry == null || selectedCity == null){
                          setState(() {isShowUI = false;});
                        }
                      }else{
                        setState(() {isShowUI = false;});
                      }
                    },
                    style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                    child: isLoading?Padding(padding: EdgeInsets.all(10.0), child: Text("Wait..",style: TextStyle(fontSize: 20,color: Colors.white.withValues(alpha: 0.5)),),):Padding(padding: EdgeInsets.all(10.0), child: Text("SHOW INFO",style: TextStyle(fontSize: 20),),)
                ),
                /// <<< Submit Button Start Here ===============================
            
              ],
            ),
          ),
        )
      ),
    );
  }
}
