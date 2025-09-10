class FamilyMember {
  DateTime _birthDate;
  String name;
  String relation;

  FamilyMember({
    required this.name,
    required this.relation,
    required DateTime birthDate,
  }) : _birthDate = birthDate;

  DateTime get birthDate => _birthDate;

  set birthDate(DateTime value) {
    final now = DateTime.now();
    if (value.isBefore(now)) {
      _birthDate = value;
    } else {
      throw ArgumentError('Birth date cannot be in the future.');
    }
  }

  int calculateAge() {
    final today = DateTime.now();
    int age = today.year - _birthDate.year;
    if (today.month < _birthDate.month ||
        (today.month == _birthDate.month && today.day < _birthDate.day)) {
      age--;
    }
    return age;
  }

  void updateRelation(String newRelation) {
    final validRelations = [
      'parent',
      'child',
      'sibling',
      'grandparent',
      'cousin',
      'spouse'
    ];
    if (validRelations.contains(newRelation.toLowerCase())) {
      relation = newRelation;
    } else {
      throw ArgumentError('Invalid relation type.');
    }
  }
}