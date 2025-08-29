int chisocu = 130;
int chisomoi  = 180;

int sodien = chisomoi - chisocu;
int sotien = 0;


void main (){
  if(sodien <=50){
    sotien = sodien * 1000;
  }else if(sodien <=100) {
    sotien = 50 * 1000 + (sodien - 50) * 2000;
  }else{
    sotien = 58 * 1000 +  50 * 2000 + (sodien - 100) * 3500;
  }
  print("chi so cu: $chisocu");
  print("chi so moi: $chisomoi");
  print("so dien: $sodien");
  print("so tien: $sotien");
}