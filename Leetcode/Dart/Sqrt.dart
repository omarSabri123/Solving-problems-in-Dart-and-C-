class Solution{
    int mySqrt(int x){
      int Left =  1 ;//
      int Rigth = x ;//
      int Mid = 0 ;
      int ans  = 0 ;
      while(Left <= Rigth){
          Mid = (Left + Rigth) ~/ 2 ;// 3 
          if(Mid * Mid == x)return Mid ;
          else if(Mid * Mid > x)Rigth = Mid - 1 ;//2  
          else if(Mid * Mid < x){
              ans = Mid ;// 2 
              Left = Mid +  1 ;//3 
          }
      }
      return ans ;
  }
}
void main(){
      Solution ob1  = Solution();
      int x  = 50 ;
      print(ob1.mySqrt(x));
}