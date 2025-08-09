import 'package:flutter/material.dart';
import 'order_service.dart';

class ParcelDetailsScreen extends StatefulWidget {
  const ParcelDetailsScreen({Key? key}) : super(key: key);

  @override
  State<ParcelDetailsScreen> createState() => _ParcelDetailsScreenState();
}

class _ParcelDetailsScreenState extends State<ParcelDetailsScreen> {
  final TextEditingController _receiversNameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _instructionsController = TextEditingController();
  final TextEditingController _parcelValueController = TextEditingController();

  String? _selectedParcelType;
  double _parcelWeight = 2.5;
  String _selectedRide = 'BIKE';
  bool _isLoading = false;

  final List<Map<String, String>> _parcelTypes = [
    {'value': 'DOCUMENTS', 'display': 'Documents'},
    {'value': 'ELECTRONICS', 'display': 'Electronics'},
    {'value': 'CLOTHES', 'display': 'Clothes'},
    {'value': 'HOMEMADE_FOOD', 'display': 'Homemade Food'},
    {'value': 'GIFTS', 'display': 'Gifts'},
    {'value': 'COSMETICS', 'display': 'Cosmetics'},
    {'value': 'MEDICINE', 'display': 'Medicine'},
    {'value': 'ACCESSORIES', 'display': 'Accessories'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Parcel Details',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Receiver's Name
            _buildTextFieldSection(
              'Receivers Name',
              'Enter Receivers name',
              _receiversNameController,
            ),
            const SizedBox(height: 20),

            // Contact Number
            _buildTextFieldSection(
              'Contact Number',
              'Enter contact Number',
              _contactController,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 20),

            // Additional Instructions
            _buildTextFieldSection(
              'Additional Instruction',
              'Give Additional Instruction',
              _instructionsController,
              maxLines: 3,
            ),
            const SizedBox(height: 20),

            // Parcel Type Dropdown
            _buildDropdownSection(),
            const SizedBox(height: 20),

            // Parcel Value
            _buildTextFieldSection(
              'Parcel Value',
              'Give product value amount',
              _parcelValueController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),

            // Parcel Weight Slider
            _buildWeightSlider(),
            const SizedBox(height: 30),

            // Ride Selection
            _buildRideSelection(),
            const SizedBox(height: 40),

            // Continue Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _handleContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  disabledBackgroundColor: Colors.grey[300],
                ),
                child: _isLoading
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
                    : const Text(
                  'Continue',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextFieldSection(
      String label,
      String hint,
      TextEditingController controller, {
        TextInputType keyboardType = TextInputType.text,
        int maxLines = 1,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.grey[50],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF4CAF50)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Parcel Type',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedParcelType,
              hint: const Text(
                'Select parcel type',
                style: TextStyle(color: Colors.grey),
              ),
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down),
              items: _parcelTypes.map((type) {
                return DropdownMenuItem<String>(
                  value: type['value'],
                  child: Text(type['display']!),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedParcelType = newValue;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWeightSlider() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Parcel Weight',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),

        Text(
          '${_parcelWeight.toStringAsFixed(1)}Kg - 5Kg',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF4CAF50),
          ),
        ),
        const SizedBox(height: 8),

        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: const Color(0xFF4CAF50),
            inactiveTrackColor: Colors.grey[300],
            thumbColor: const Color(0xFF4CAF50),
            overlayColor: const Color(0xFF4CAF50).withOpacity(0.2),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
          ),
          child: Slider(
            value: _parcelWeight,
            min: 0,
            max: 5,
            divisions: 50,
            onChanged: (double value) {
              setState(() {
                _parcelWeight = value;
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRideSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Select Ride',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: _buildRideOption(
                'BIKE',
                'Bike',
                Icons.motorcycle,
                _selectedRide == 'BIKE',
              ),
            ),
            const SizedBox(width: 16),

            Expanded(
              child: _buildRideOption(
                'CAR',
                'Car',
                Icons.directions_car,
                _selectedRide == 'CAR',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRideOption(String value, String label, IconData icon, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRide = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4CAF50).withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[300]!,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : Colors.grey[600],
                size: 30,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isSelected ? const Color(0xFF4CAF50) : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // COMPLETE IMPLEMENTATION OF _handleContinue function
  Future<void> _handleContinue() async {
    // Validate required fields
    if (_receiversNameController.text.trim().isEmpty) {
      _showSnackBar('Please enter receiver\'s name', Colors.red);
      return;
    }

    if (_contactController.text.trim().isEmpty) {
      _showSnackBar('Please enter contact number', Colors.red);
      return;
    }

    if (_selectedParcelType == null) {
      _showSnackBar('Please select parcel type', Colors.red);
      return;
    }

    if (_parcelValueController.text.trim().isEmpty) {
      _showSnackBar('Please enter parcel value', Colors.red);
      return;
    }

    // Validate contact number format (basic validation)
    if (!RegExp(r'^[+]?[0-9\s\-\(\)]{10,}$').hasMatch(_contactController.text.trim())) {
      _showSnackBar('Please enter a valid contact number', Colors.red);
      return;
    }

    // Validate parcel value is a number
    final parcelValue = double.tryParse(_parcelValueController.text.trim());
    if (parcelValue == null || parcelValue <= 0) {
      _showSnackBar('Please enter a valid parcel value', Colors.red);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Prepare location data (using sample coordinates for now)
      // In real app, you'd get these from the previous location selection screen
      final pickupLocation = {
        'type': 'Point',
        'address': 'Hatari Housing No.21, Wangon',
        'coordinates': [109.2396, -7.4419], // [longitude, latitude]
      };

      final destinationLocation = {
        'type': 'Point',
        'address': 'Mangunsari Park, Purwokerto City',
        'coordinates': [109.2300, -7.4200], // [longitude, latitude]
      };

      // Create order via API
      final response = await OrderService.createOrder(
        pickupLocation: pickupLocation,
        destinationLocation: destinationLocation,
        receiversName: _receiversNameController.text.trim(),
        contact: _contactController.text.trim(),
        additionalInformation: _instructionsController.text.trim(),
        parcelType: _selectedParcelType!,
        parcelValue: parcelValue,
        minParcelWeight: _parcelWeight,
        maxParcelWeight: _parcelWeight + 0.5, // Slightly higher for range
        ride: _selectedRide,
      );

      if (response.success) {
        _showSnackBar('Order created successfully!', const Color(0xFF4CAF50));

        // Navigate to searching rider screen after successful order creation
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) {
            Navigator.pushNamed(context, '/searching-rider');
          }
        });
      } else {
        _showSnackBar(response.message ?? 'Failed to create order', Colors.red);
      }
    } catch (e) {
      _showSnackBar('An error occurred. Please try again.', Colors.red);
      print('Error creating order: $e'); // For debugging
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _receiversNameController.dispose();
    _contactController.dispose();
    _instructionsController.dispose();
    _parcelValueController.dispose();
    super.dispose();
  }
}