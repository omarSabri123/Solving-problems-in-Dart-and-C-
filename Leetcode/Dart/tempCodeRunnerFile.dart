int Left =  1 ;//
      int Rigth = x ;//
      while(Left <= Rigth){
          int Mid = Left + Rigth ~/ 2 ;// 8  
          if(Mid * Mid == x)return Mid ;
          else if(Mid * Mid > x){
                Rigth = Mid - 1 ;//7
          } //8
          else if(Mid * Mid < x){
              int ans = Mid ;//7 
              Left = Mid +  1 ;//8 
          }
      }