import 'package:flutter/material.dart';

class ParcelTypeSelectionScreen extends StatefulWidget {
  const ParcelTypeSelectionScreen({Key? key}) : super(key: key);

  @override
  State<ParcelTypeSelectionScreen> createState() => _ParcelTypeSelectionScreenState();
}

class _ParcelTypeSelectionScreenState extends State<ParcelTypeSelectionScreen> {
  String? _selectedParcelType;

  final List<Map<String, dynamic>> _parcelTypes = [
    {
      'id': 'homemade_food',
      'title': 'Homemade food',
      'subtitle': 'Home-cooked meals',
      'icon': Icons.restaurant,
      'color': Color(0xFF4CAF50),
    },
    {
      'id': 'clothes',
      'title': 'Clothes',
      'subtitle': 'Folded or packed securely.',
      'icon': Icons.checkroom,
      'color': Color(0xFF4CAF50),
    },
    {
      'id': 'documents',
      'title': 'Documents',
      'subtitle': 'No Passport or bank cheques',
      'icon': Icons.description,
      'color': Color(0xFF4CAF50),
    },
    {
      'id': 'gifts',
      'title': 'Gifts',
      'subtitle': 'Flowers, cards, chocolates, and others',
      'icon': Icons.card_giftcard,
      'color': Color(0xFF4CAF50),
    },
    {
      'id': 'cosmetics',
      'title': 'Cosmetics',
      'subtitle': 'Makeup, skincare, or hygiene products.',
      'icon': Icons.face,
      'color': Color(0xFF4CAF50),
    },
    {
      'id': 'medicine',
      'title': 'Medicine',
      'subtitle': 'Prescription or over the counter medicines',
      'icon': Icons.medical_services,
      'color': Color(0xFF4CAF50),
    },
    {
      'id': 'accessories',
      'title': 'Accessories',
      'subtitle': 'Watches, jewelry, bags, shoes etc.',
      'icon': Icons.shopping_bag,
      'color': Color(0xFF4CAF50),
    },
    {
      'id': 'electronics',
      'title': 'Electronics',
      'subtitle': 'Stationery, small tools, or household items',
      'icon': Icons.devices,
      'color': Color(0xFF4CAF50),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _parcelTypes.length,
              itemBuilder: (context, index) {
                final parcelType = _parcelTypes[index];
                return _buildParcelTypeCard(parcelType);
              },
            ),
          ),

          // Continue Button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _selectedParcelType != null ? _handleContinue : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  disabledBackgroundColor: Colors.grey[300],
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParcelTypeCard(Map<String, dynamic> parcelType) {
    final isSelected = _selectedParcelType == parcelType['id'];

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedParcelType = parcelType['id'];
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF4CAF50) : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: parcelType['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                parcelType['icon'],
                color: parcelType['color'],
                size: 24,
              ),
            ),
            const SizedBox(width: 16),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    parcelType['title'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    parcelType['subtitle'],
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

            // Selection indicator
            if (isSelected)
              Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: Color(0xFF4CAF50),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 16,
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _handleContinue() {
    // Navigate to searching rider screen
    Navigator.pushNamed(context, '/searching-rider');
  }
}