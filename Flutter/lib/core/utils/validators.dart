import 'package:form_field_validator/form_field_validator.dart';

class Validators {
  /// Email Validator
  static MultiValidator email(String? fieldName) => MultiValidator([
    RequiredValidator(errorText: '${fieldName ?? 'Email'} không được rỗng'),
    EmailValidator(errorText: 'Vui lòng nhập đúng định dạng email'),
  ]);

  /// Password Validator
  // static final password = MultiValidator([
  //   RequiredValidator(errorText: 'Mật khẩu không được rỗng'),
  //   MinLengthValidator(8, errorText: 'Mật khẩu phải dài ít nhất 8 chữ số'),
  //   PatternValidator(r'(?=.*?[#?!@$%^&*-])',
  //       errorText: 'Mật khẩu phải có ít nhất một ký tự đặc biệt')
  // ]);
  static final password = MultiValidator([
    RequiredValidator(errorText: 'Mật khẩu không được rỗng'),
    MinLengthValidator(8, errorText: 'Mật khẩu phải dài ít nhất 8 ký tự'),
    PatternValidator(r'^(?!.*[ăâđêôơưáàảãạéèẻẽẹíìỉĩịóòỏõọúùủũụýỳỷỹỵĂÂĐÊÔƠƯÁÀẢÃẠÉÈẺẼẸÍÌỈĨỊÓÒỎÕỌÚÙỦŨỤÝỲỶỸỴ])',
        errorText: 'Không được chứa ký tự tiếng Việt'),
    PatternValidator(r'(?=.*[A-Z])', errorText: 'Phải có ít nhất 1 chữ in hoa'),
    PatternValidator(r'(?=.*[a-z])', errorText: 'Phải có ít nhất 1 chữ thường'),
    PatternValidator(r'(?=.*[0-9])', errorText: 'Phải có ít nhất 1 chữ số'),
    PatternValidator(r'(?=.*?[#?!@$%^&*-])',
        errorText: 'Phải có ít nhất 1 ký tự đặc biệt'),
  ]);

  /// Required Validator with Optional Field Name
  static RequiredValidator requiredWithFieldName(String? fieldName) =>
      RequiredValidator(errorText: '${fieldName ?? 'Trường'} không được rỗng');

  /// Plain Required Validator
  static final required = RequiredValidator(errorText: 'Trường không được rỗng');
}
