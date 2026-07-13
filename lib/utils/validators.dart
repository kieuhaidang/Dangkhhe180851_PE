class Validators {
  Validators._();

  static final RegExp _emailRegExp = RegExp(
    r'^[\w\.\-]+@[\w\-]+\.[a-zA-Z]{2,}$',
  );

  static String? validateFullName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Họ và tên không được để trống';
    }
    if (trimmed.length < 2) {
      return 'Họ và tên tối thiểu 2 ký tự';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty || !_emailRegExp.hasMatch(trimmed)) {
      return 'Email không đúng định dạng';
    }
    return null;
  }

  static String? validateAvatar(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Vui lòng chọn ảnh đại diện';
    }
    return null;
  }
}
