import 'package:equatable/equatable.dart';

class ReciterEntity extends Equatable {
  final int id;
  final String name;
  final String serverUrl;

  const ReciterEntity({
    required this.id,
    required this.name,
    required this.serverUrl,
  });

  String getSuraAudioUrl(int suraNumber) {
    if (serverUrl.isEmpty) return '';
    final paddedIndex = suraNumber.toString().padLeft(3, '0');
    final base = serverUrl.endsWith('/') ? serverUrl : '$serverUrl/';
    return '$base$paddedIndex.mp3';
  }

  @override
  List<Object?> get props => [id, name, serverUrl];
}
