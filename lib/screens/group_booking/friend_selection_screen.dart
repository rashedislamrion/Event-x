import 'package:flutter/material.dart';
import 'dart:ui';
import '../../models/group_booking_model.dart';
import 'seat_assignment_screen.dart';

class FriendSelectionScreen extends StatefulWidget {
  final List<dynamic> selectedSeats;
  final String eventName;
  final double seatPrice;
  
  const FriendSelectionScreen({
    super.key,
    required this.selectedSeats,
    required this.eventName,
    required this.seatPrice,
  });
  
  @override
  State<FriendSelectionScreen> createState() => _FriendSelectionScreenState();
}

class _FriendSelectionScreenState extends State<FriendSelectionScreen> {
  final List<Friend> _selectedFriends = [];
  final _searchController = TextEditingController();
  List<Friend> _filteredFriends = MockFriendsData.mockFriends;
  
  @override
  void initState() {
    super.initState();
    _searchController.addListener(_filterFriends);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
  
  void _filterFriends() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredFriends = MockFriendsData.mockFriends
          .where((f) => 
              f.name.toLowerCase().contains(query) ||
              f.phone.contains(query))
          .toList();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final requiredFriends = widget.selectedSeats.length;
    final canContinue = _selectedFriends.length == requiredFriends;
    
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Text('Invite Friends', style: TextStyle(color: Colors.white)),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // Info Card
          _buildInfoCard(requiredFriends),
          
          // Search Bar
          _buildSearchBar(),
          
          // Selected Friends Chips
          if (_selectedFriends.isNotEmpty) _buildSelectedChips(),
          
          // Friends List
          Expanded(
            child: _buildFriendsList(),
          ),
          
          // Continue Button
          _buildContinueButton(canContinue),
        ],
      ),
    );
  }
  
  Widget _buildInfoCard(int requiredFriends) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF2979FF).withValues(alpha: 0.2),
            const Color(0xFFFF6B9D).withValues(alpha: 0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF2979FF).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.people, color: Color(0xFF2979FF), size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select $requiredFriends friends',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'You have ${widget.selectedSeats.length} seats selected',
                  style: const TextStyle(
                    color: Color(0xFF9E9E9E),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${_selectedFriends.length}/$requiredFriends',
            style: TextStyle(
              color: _selectedFriends.length == requiredFriends
                  ? const Color(0xFF4CAF50)
                  : const Color(0xFFFF9800),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: TextField(
        controller: _searchController,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Search friends...',
          hintStyle: const TextStyle(color: Color(0xFF616161)),
          border: InputBorder.none,
          icon: const Icon(Icons.search, color: Color(0xFF9E9E9E)),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Color(0xFF9E9E9E)),
                  onPressed: () {
                    _searchController.clear();
                  },
                )
              : null,
        ),
      ),
    );
  }
  
  Widget _buildSelectedChips() {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _selectedFriends.length,
        itemBuilder: (context, index) {
          final friend = _selectedFriends[index];
          return Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2979FF), Color(0xFF1565C0)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  friend.avatar ?? '👤',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(width: 6),
                Text(
                  friend.name.split(' ')[0],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedFriends.remove(friend);
                    });
                  },
                  child: const Icon(Icons.close, color: Colors.white, size: 16),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildFriendsList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _filteredFriends.length,
      itemBuilder: (context, index) {
        final friend = _filteredFriends[index];
        final isSelected = _selectedFriends.contains(friend);
        final isDisabled = !isSelected && 
            _selectedFriends.length >= widget.selectedSeats.length;
        
        return _buildFriendCard(friend, isSelected, isDisabled);
      },
    );
  }
  
  Widget _buildFriendCard(Friend friend, bool isSelected, bool isDisabled) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF2979FF).withValues(alpha: 0.2)
                  : const Color(0xFF1A1A1A).withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF2979FF)
                    : Colors.white.withValues(alpha: 0.1),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: isDisabled
                    ? null
                    : () {
                        setState(() {
                          if (isSelected) {
                            _selectedFriends.remove(friend);
                          } else {
                            _selectedFriends.add(friend);
                          }
                        });
                      },
                borderRadius: BorderRadius.circular(16),
                child: Row(
                  children: [
                    // Avatar
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isSelected
                              ? [const Color(0xFF2979FF), const Color(0xFF1565C0)]
                              : [const Color(0xFF424242), const Color(0xFF212121)],
                        ),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: Text(
                          friend.avatar ?? '👤',
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    
                    // Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            friend.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            friend.phone,
                            style: const TextStyle(
                              color: Color(0xFF9E9E9E),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Checkbox
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF2979FF)
                            : Colors.transparent,
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF2979FF)
                              : const Color(0xFF616161),
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: isSelected
                          ? const Icon(Icons.check, color: Colors.white, size: 16)
                          : null,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildContinueButton(bool canContinue) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFF0D0D0D),
        border: Border(
          top: BorderSide(color: Color(0xFF1E1E1E)),
        ),
      ),
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: canContinue
              ? const LinearGradient(
                  colors: [Color(0xFF2979FF), Color(0xFF1565C0)],
                )
              : null,
          color: canContinue ? null : const Color(0xFF2A2A2A),
          borderRadius: BorderRadius.circular(28),
          boxShadow: canContinue
              ? [
                  BoxShadow(
                    color: const Color(0xFF2979FF).withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ]
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: canContinue
                ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SeatAssignmentScreen(
                          selectedSeats: widget.selectedSeats,
                          selectedFriends: _selectedFriends,
                          eventName: widget.eventName,
                          seatPrice: widget.seatPrice,
                        ),
                      ),
                    );
                  }
                : null,
            borderRadius: BorderRadius.circular(28),
            child: Center(
              child: Text(
                canContinue
                    ? 'Assign Seats'
                    : 'Select ${widget.selectedSeats.length} Friends',
                style: TextStyle(
                  color: canContinue ? Colors.white : const Color(0xFF616161),
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
