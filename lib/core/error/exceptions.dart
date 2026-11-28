class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'Server error occurred']);
}

class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'Cache error occurred']);
}

class LocationException implements Exception {
  final String message;
  const LocationException([this.message = 'Location error occurred']);
}
