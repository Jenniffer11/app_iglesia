class DepartmentUnit {
  const DepartmentUnit({
    required this.id,
    required this.name,
    this.category = 'general',
    this.isActive = true,
  });

  final String id;
  final String name;
  final String category;
  final bool isActive;

  DepartmentUnit copyWith({
    String? id,
    String? name,
    String? category,
    bool? isActive,
  }) {
    return DepartmentUnit(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      isActive: isActive ?? this.isActive,
    );
  }
}
