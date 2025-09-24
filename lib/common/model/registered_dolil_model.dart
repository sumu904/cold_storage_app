/*
class RegisteredDolilModel {
  final String id;
  final String name;
  final String imageAsset;
  final int noOfSack;

  RegisteredDolilModel({
    required this.id,
    required this.name,
    required this.imageAsset,
    required this.noOfSack,
  });

  factory RegisteredDolilModel.fromJson(Map<String, dynamic> json) {
    final sackValue = json['no of sack'];

    return RegisteredDolilModel(
      id: json['id'].toString(),
      name: json['name'] as String? ?? 'Unknown Dolil',
      imageAsset: json['image'] as String? ?? 'assets/images/default.png',
      noOfSack: (sackValue != null && sackValue.toString().isNotEmpty)
          ? int.tryParse(sackValue.toString()) ?? 0
          : 0,
    );
  }
}*/
