import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/city_model.dart';
import 'widgets/city_item.dart';
import 'widgets/location_search.dart';

class LocationSelectorSheet extends StatefulWidget {
  final String? currentCity;

  const LocationSelectorSheet({super.key, this.currentCity});

  @override
  State<LocationSelectorSheet> createState() => _LocationSelectorSheetState();
}

class _LocationSelectorSheetState extends State<LocationSelectorSheet> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  late String _selectedCity;

  @override
  void initState() {
    super.initState();
    _selectedCity = widget.currentCity ?? 'Dhaka';
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<City> get _filteredCities {
    if (_searchQuery.isEmpty) return cities;
    return cities
        .where(
          (city) =>
              city.name.toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Color(0xFF0A0A0A),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          _buildHeader(context),
          LocationSearch(
            controller: _searchController,
            onChanged: (val) => setState(() => _searchQuery = val),
          ),
          _buildCurrentLocationButton(),
          Expanded(
            child: _searchQuery.isEmpty
                ? _buildNormalList()
                : _buildFilteredList(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Select Location", style: AppTypography.title(size: 22)),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close, color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentLocationButton() {
    return InkWell(
      onTap: () => _handleCurrentLocation(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          children: [
            const Icon(Icons.my_location, color: Color(0xFF00BCD4), size: 20),
            const SizedBox(width: 12),
            Text(
              "Use Current Location",
              style: AppTypography.body(
                size: 15,
                color: const Color(0xFF00BCD4),
              ).copyWith(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNormalList() {
    final popular = cities.where((c) => c.isPopular).toList();
    final others = cities.where((c) => !c.isPopular).toList();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader("POPULAR CITIES"),
          ...popular.map((city) => _buildCityItem(city)),
          _buildSectionHeader("OTHER LOCATIONS"),
          ...others.map((city) => _buildCityItem(city)),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildFilteredList() {
    if (_filteredCities.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, color: Color(0xFF757575), size: 48),
            const SizedBox(height: 16),
            Text(
              "No cities found",
              style: AppTypography.body(color: const Color(0xFF757575)),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: _filteredCities.length,
      itemBuilder: (context, index) => _buildCityItem(_filteredCities[index]),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
      child: Text(
        title,
        style: AppTypography.label(
          color: const Color(0xFF757575),
          size: 12,
        ).copyWith(letterSpacing: 1.5, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildCityItem(City city) {
    final navigator = Navigator.of(context);
    return CityItem(
      city: city,
      isSelected: _selectedCity == city.name,
      onTap: () {
        setState(() => _selectedCity = city.name);
        Future.delayed(const Duration(milliseconds: 200), () {
          if (context.mounted) {
            navigator.pop(city.name);
          }
        });
      },
    );
  }

  void _handleCurrentLocation() {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Color(0xFF00BCD4)),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      if (!context.mounted) return;
      navigator.pop(); // Close loading

      messenger.showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.location_on, color: Color(0xFF00BCD4)),
              const SizedBox(width: 8),
              const Text("Location detected: Dhaka"),
            ],
          ),
          backgroundColor: const Color(0xFF1A1A1A),
          behavior: SnackBarBehavior.floating,
        ),
      );

      navigator.pop("Dhaka");
    });
  }
}
