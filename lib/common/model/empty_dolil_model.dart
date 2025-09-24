/*class EmptyDolilModel {
  final String id;
  final String imageAsset;

  EmptyDolilModel({
    required this.id,
    required this.imageAsset,
  });

  factory EmptyDolilModel.fromJson(Map<String, dynamic> json) {
    return EmptyDolilModel(
      id: json['id'].toString(),
      imageAsset: (json['image'] as String?) ?? 'assets/images/default.png',
    );
  }
}*/

