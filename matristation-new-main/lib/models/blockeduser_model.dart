import 'package:equatable/equatable.dart';

class BlockedUser extends Equatable {
  final String id;
  final String username;
  final DateTime blockedAt;

  const BlockedUser({
    required this.id,
    required this.username,
    required this.blockedAt,
  });

  @override
  List<Object> get props => [id, username, blockedAt];
}