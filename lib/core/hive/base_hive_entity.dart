// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:hive_flutter/hive_flutter.dart';

abstract class BaseHiveEntity extends HiveObject {
  @HiveField(0)
  String id;

  BaseHiveEntity({required this.id});
}
