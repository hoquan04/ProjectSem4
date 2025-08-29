void main(){
  int score = 50;
  String level = "";
  if(score <= 20){
      level = "Soil";
  }else if(score >= 21 && score <= 50){
    level = "Stone";
  }
  else if(score >= 51 && score <= 100){
    level = "Copper";
  }
  else if(score >= 101 && score <= 150){
    level = "Sliver";
  }
  else if(score >= 151 && score <= 200){
    level = "Gold";
  }else{
    level = "Diamond";
  }
  print("Game thu voi so diem la $score level $level");
}