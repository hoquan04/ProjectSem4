enum BrandStatus {
  inactive,
  active,
  pending,
  archived,
}

extension BrandStatusExtension on BrandStatus {
  int get value {
    switch (this) {
      case BrandStatus.inactive:
        return 1;
      case BrandStatus.active:
        return 0;
      case BrandStatus.pending:
        return 2;
      case BrandStatus.archived:
        return 3;
    }
  }

  static BrandStatus fromInt(int value) {
    switch (value) {
      case 0:
        return BrandStatus.active;
      case 1:
        return BrandStatus.inactive;
      case 2:
        return BrandStatus.pending;
      case 3:
        return BrandStatus.archived;
      default:
        throw Exception('Unknown BrandStatus value: $value');
    }
  }

  String get label {
    switch (this) {
      case BrandStatus.active:
        return 'Hoạt động';
      case BrandStatus.inactive:
        return 'Không hoạt động';
      case BrandStatus.pending:
        return 'Chờ duyệt';
      case BrandStatus.archived:
        return 'Đã lưu trữ';
    }
  }

  String get name => toString().split('.').last;
}
