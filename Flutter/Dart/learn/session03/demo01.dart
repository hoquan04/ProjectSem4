void main(){
 var sum = sumdigital(998);
 print("Tổng số của các ký số: " + sum.toString());
 var scores = caculateScore(5, 3, 5);
 print("số điểm của đội bóng là : $scores");
 ShowTeam(fnCalSore, teamName: "realMadrid", wins: 3, draws: 5 ,loses: 7);

 print('--------------------------------------------------');
 boxDialog(300, 500, msg: "Wellcome to language dart");
 print('--------------------------------------------------');
 boxDialog(300, 500, msg: "Bạn có muốn xóa không", fgcolor: colors.gray, align: Alignments.bottom, bgColor: colors.blue, butt: buttons.Ok);


 print("----------------------------------------------------");
 var result = sendData("https://hanam88.com/api/v1/Students", Methods.Post,
     data: "{'studentId':'S001','FullName':'Charles Chung'}");
 print(result);
}

int sumdigital(int number){
  int s = 0;
  if(number < 10000){
    s = (number ~/ 1000) + (number % 1000) ~/ 100 +(number % 100) ~/ 10 + number % 10 ;
  }
  return s;
}

int caculateScore([int wins = 0, int draws = 0, int loses = 0]){
  return wins * 3 + draws + loses * 0;
}


void ShowTeam(Function fnCalSore, {required String teamName, int wins = 0, int draws = 0, loses = 0}){
  print("Tên đội bóng: $teamName");
  print("Số trận thắng: $wins");
  print("Số trận hòa: $draws");
  print("Số trận thua: $loses");
  print("Số điểm của đội bóng "+ fnCalSore(wins, draws,loses ).toString());
}

Function fnCalSore  = (w, d, l) => w * 3 + d + 1 + l * 0;


enum colors  {red , blue, green, gray, pink, yellow, white}

enum Alignments  {right, left, bottom, top}

enum buttons {Ok, YesNo, OkCacel, OkCancelRetry}

void boxDialog(int width, int height, {required String msg, Alignments align = Alignments.left, colors bgColor = colors.red, colors fgcolor = colors.green, buttons butt = buttons.YesNo, String? title}){
  print("Tiêu đề: $title");
  print("Thông báo"+ msg);
  print("Cao: $height\nRộng $width\nMàu nền $bgColor\n Màu chũ $fgcolor\nNội dùng Căn lề $align");
  print("Nút $butt");
}


enum Methods { Post, Put, Get, Delete, Optional }
//khai báo enum ContentType
enum ContentType { JSON, XML }
//tạo hàm PostData tới 1 url - chỉ in thông tin
String sendData(String url, Methods method,
    {ContentType contentType = ContentType.JSON, String? token, String? data}) {
  print("Sending............");
  print("Content Type: $contentType");
  print("Method: $method");
  print("Token: $token");
  print("Data: $data");
  return "Suceess!";
}
