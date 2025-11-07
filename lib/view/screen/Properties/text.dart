import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ComparePropertiesPage extends StatefulWidget {
  @override
  _ComparePropertiesPageState createState() => _ComparePropertiesPageState();
}

class _ComparePropertiesPageState extends State<ComparePropertiesPage> {
  Map<String, String>? selectedProperty1;
  Map<String, String>? selectedProperty2;

  final List<Map<String, String>> properties = [
    {
      "name": "Chalet",
      "price": "EGP 11,500,000",
      "bedrooms": "2",
      "bathrooms": "2",
      "size": "110 m²",
      "location": "New Cairo",
      "image": "assets/images/h1.webp",
    },
    {
      "name": "Apartment",
      "price": "EGP 10,500,000",
      "bedrooms": "2",
      "bathrooms": "2",
      "size": "100 m²",
      "location": "New Cairo",
      "image": "assets/images/h2.webp",
    },
  ];

  void _showPropertySelection(int propertyNumber) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            children: [
              Text(
                "Select Property",
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12.h),
              Expanded(
                child: ListView.builder(
                  itemCount: properties.length,
                  itemBuilder: (context, index) {
                    final property = properties[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (propertyNumber == 1)
                            selectedProperty1 = property;
                          else
                            selectedProperty2 = property;
                        });
                        Navigator.pop(context);
                      },
                      child: Card(
                        margin: EdgeInsets.symmetric(vertical: 8.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        elevation: 2,
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: Image.asset(
                                  property["image"]!,
                                  height: 70.h,
                                  width: 70.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      property["name"]!,
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      property["price"]!,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: Colors.green[700],
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.location_on,
                                          size: 14.sp,
                                          color: Colors.grey,
                                        ),
                                        SizedBox(width: 4.w),
                                        Text(
                                          property["location"]!,
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildSelectPropertyBox({
    required String title,
    required VoidCallback onTap,
    required Color borderColor,
    required Color buttonColor,
    required IconData icon,
    Map<String, String>? selectedProperty,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 220.h,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: borderColor, width: 1.5),
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 6.r,
              offset: Offset(0, 4),
            ),
          ],
        ),
        padding: EdgeInsets.all(16.r),
        child:
            selectedProperty == null
                ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 28.r,
                      backgroundColor: borderColor.withOpacity(0.1),
                      child: Icon(icon, size: 30.sp, color: borderColor),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "Tap to choose a property",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                )
                : Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Image.asset(
                        selectedProperty["image"]!,
                        height: 80.h,
                        width: 80.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selectedProperty["name"]!,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            selectedProperty["price"]!,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.green[700],
                            ),
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                size: 14.sp,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                selectedProperty["location"]!,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
      ),
    );
  }

  DataRow _buildDataRow(String label, String? value1, String? value2) {
    return DataRow(
      cells: [
        DataCell(Text(label)),
        DataCell(Text(value1 ?? "-")),
        DataCell(Text(value2 ?? "-")),
      ],
    );
  }

  Widget buildComparisonTable(String title, List<DataRow> rows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.compare_arrows, color: Colors.blue),
            SizedBox(width: 8.w),
            Text(
              title,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        DataTable(
          columnSpacing: 16.w,
          headingRowColor: MaterialStateProperty.all(Colors.blue.shade50),
          columns: [
            DataColumn(label: Text("Feature")),
            DataColumn(label: Text("Property 1")),
            DataColumn(label: Text("Property 2")),
          ],
          rows: rows,
        ),
      ],
    );
  }

  Widget buildAIComparisonBox(String text) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 16.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade50, Colors.blue.shade100],
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.auto_awesome, color: Colors.blue, size: 28.sp),
          SizedBox(width: 12.w),
          Expanded(child: Text(text, style: TextStyle(fontSize: 14.sp))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Compare Properties")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: buildSelectPropertyBox(
                    title: "Property 1",
                    onTap: () => _showPropertySelection(1),
                    borderColor: Colors.blue,
                    buttonColor: Colors.blue,
                    icon: Icons.home_outlined,
                    selectedProperty: selectedProperty1,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: buildSelectPropertyBox(
                    title: "Property 2",
                    onTap: () => _showPropertySelection(2),
                    borderColor: Colors.orange,
                    buttonColor: Colors.orange,
                    icon: Icons.apartment,
                    selectedProperty: selectedProperty2,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            if (selectedProperty1 != null && selectedProperty2 != null) ...[
              buildComparisonTable("Property Details Comparison", [
                _buildDataRow(
                  "Property Type",
                  selectedProperty1!["name"],
                  selectedProperty2!["name"],
                ),
                _buildDataRow(
                  "Price",
                  selectedProperty1!["price"],
                  selectedProperty2!["price"],
                ),
                _buildDataRow(
                  "Bedrooms",
                  selectedProperty1!["bedrooms"],
                  selectedProperty2!["bedrooms"],
                ),
                _buildDataRow(
                  "Bathrooms",
                  selectedProperty1!["bathrooms"],
                  selectedProperty2!["bathrooms"],
                ),
                _buildDataRow(
                  "Square Footage",
                  selectedProperty1!["size"],
                  selectedProperty2!["size"],
                ),
              ]),
              SizedBox(height: 24.h),
              buildComparisonTable("Amenities Comparison", [
                _buildDataRow("AC", "✓", "✓"),
                _buildDataRow("Balcony", "✓", "✗"),
                _buildDataRow("Swimming Pool", "✓", "✓"),
                _buildDataRow("BBQ Area", "✗", "✓"),
                _buildDataRow("Security", "✓", "✓"),
                _buildDataRow("Fitness Center", "✓", "✗"),
                _buildDataRow("Parking Garage", "✓", "✓"),
                _buildDataRow("Smart Thermostat", "✗", "✓"),
              ]),
              SizedBox(height: 24.h),
              buildAIComparisonBox(
                "\uD83E\uDD16 Based on your selection, Property 1 offers better value for space and amenities, while Property 2 is more budget-friendly.",
              ),
            ],
          ],
        ),
      ),
    );
  }
}
