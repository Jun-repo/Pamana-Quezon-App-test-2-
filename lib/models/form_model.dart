class FormModel {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final String fileSize;
  final String storageLocation;

  FormModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.fileSize,
    required this.storageLocation,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'fileSize': fileSize,
      'storageLocation': storageLocation,
    };
  }

  factory FormModel.fromMap(Map<String, dynamic> map) {
    return FormModel(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      createdAt: DateTime.parse(map['createdAt']),
      fileSize: map['fileSize'],
      storageLocation: map['storageLocation'],
    );
  }
}
