double calculateBmi(int heightCm, int weightKg) {
  final heightMeters = heightCm / 100;
  return weightKg / (heightMeters * heightMeters);
}
