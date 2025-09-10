import 'family_member.dart';

void main() {
  // Create a sample family member
  final selvieno = FamilyMember(
    name: 'selvieno',
    relation: 'grandparent',
    birthDate: DateTime(1940, 9, 7),
  );

  // Display details in the terminal
  print('👤 Family Member Details');
  print('Name: ${selvieno.name}');
  print('Relation: ${selvieno.relation}');
  print('Birthdate: ${formatDate(selvieno.birthDate)}');
  print('Age: ${selvieno.calculateAge()}');

  // Try updating relation
  try {
    selvieno.updateRelation('grandparent');
    print('Updated Relation: ${selvieno.relation}');
  } catch (e) {
    print('Error updating relation: $e');
  }

  // Try setting an invalid birthdate
  try {
    selvieno.birthDate = DateTime(1940, 9, 7);
  } catch (e) {
    print('Error setting birthdate: $e');
  }
}

// Helper function to format date
String formatDate(DateTime date) {
  return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}