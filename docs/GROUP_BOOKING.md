# Group Booking & Split Bill — Event X

Located in `lib/screens/group_booking/` and modeled in `lib/models/group_booking_model.dart`:

1. **Friend Selection (`FriendSelectionScreen`):**
   - Select friends from the contact/friend list to include in a group booking.
2. **Seat Assignment (`SeatAssignmentScreen`):**
   - Map selected venue seats to individual group members.
3. **Split Bill Summary (`SplitBillSummaryScreen`):**
   - Calculates per-person ticket shares and service fees.
4. **Payment Tracker (`PaymentTrackerScreen`):**
   - Tracks each participant's payment status (Paid / Pending) within the group order.

*Note:* Group invitations and payment statuses currently operate with local/mock state.
