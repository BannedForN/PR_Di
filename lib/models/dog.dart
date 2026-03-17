class Dog {
  final String name;
  final String imageLink;
  final String breedGroup;
  final String lifeExpectancy;
  final int energy;

  Dog({
    required this.name,
    required this.imageLink,
    required this.breedGroup,
    required this.lifeExpectancy,
    required this.energy,
  });

  factory Dog.fromJson(Map<String, dynamic> json) {
    return Dog(
      name: json['name'] ?? 'Неизвестная порода',
      imageLink: json['image_link'] ?? '',
      breedGroup: json['breed_group'] ?? 'Не указана',
      lifeExpectancy: '${json['min_life_expectancy']} - ${json['max_life_expectancy']} лет',
      energy: json['energy'] ?? 0,
    );
  }
}