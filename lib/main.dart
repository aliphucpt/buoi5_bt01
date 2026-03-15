import 'dart:io';

String? hoTen;
double soGio = 0;
double luongMoiGio = 0;
double tongLuong = 0;
double phuCap = 0;
double thueThuNhap = 0;
double tongLuongTruocThue = 0;
double luongThucLanh = 0;
void main() {
  nhapThongTin();

  tongLuong = soGio * luongMoiGio;
  if (soGio > 40){
    phuCap = 0.2 * tongLuong;
  } 

  tongLuongTruocThue = tongLuong + phuCap;

  if (tongLuongTruocThue > 10000000) {
    thueThuNhap = tongLuongTruocThue * 0.1;
  } else if (tongLuongTruocThue < 10000000 && tongLuongTruocThue > 7000000) {
    thueThuNhap = tongLuongTruocThue * 0.05;
  } else {
    thueThuNhap = tongLuongTruocThue * 0;
  };

  luongThucLanh = tongLuongTruocThue - thueThuNhap;

  inThongTin();
}

void nhapThongTin() {
  stdout.write("Nhập họ tên nhân viên: ");
  hoTen = stdin.readLineSync(); //cho phép null

  stdout.write("Nhập số giờ làm việc: ");
  soGio = double.parse(stdin.readLineSync()!); //k null

  stdout.write("Nhập số lương làm việc mỗi giờ: ");
  luongMoiGio = double.parse(stdin.readLineSync()!); //k null
}

void inThongTin() {
  print('Họ tên: $hoTen');
  print('Tổng lương trước thuế: $tongLuongTruocThue');
  print('Thuế thu nhập: $thueThuNhap');
  print('lương thực lãnh: $luongThucLanh');
}
