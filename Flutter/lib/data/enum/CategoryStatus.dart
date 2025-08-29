enum CategoryStatus {
  active,
  inactive,
  pending,
  archived,
}

extension CategoryStatusExtension on CategoryStatus {
  int get value {
    switch (this) {
      case CategoryStatus.active:
        return 0;
      case CategoryStatus.inactive:
        return 1;
      case CategoryStatus.pending:
        return 2;
      case CategoryStatus.archived:
        return 3;
    }
  }

  static CategoryStatus fromInt(int value) {
    switch (value) {
      case 0:
        return CategoryStatus.active;
      case 1:
        return CategoryStatus.inactive;
      case 2:
        return CategoryStatus.pending;
      case 3:
        return CategoryStatus.archived;
      default:
        throw Exception('Unknown CategoryStatus value: $value');
    }
  }

  String get label {
    switch (this) {
      case CategoryStatus.active:
        return 'Đang hoạt động';
      case CategoryStatus.inactive:
        return 'Không hoạt động';
      case CategoryStatus.pending:
        return 'Đang chờ';
      case CategoryStatus.archived:
        return 'Đã lưu trữ';
    }
  }

  String get name => toString().split('.').last;
}
