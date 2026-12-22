class Solution{
      int minEatingSpeed(List<int>piles,int h){
            int anc = 0 ;
            int Max = 0 ;
            for(int j = 0 ; j < piles.length ; j++)if(piles[j] > Max) Max = piles[j];
            if(piles.length == h)return Max; 
            else{
                int Left = 1 ;
                int Rigth = Max ;//30 
                int Mid = 0 ;
                while(Left <= Rigth){
                      Mid = (Left + Rigth) ~/ 2 ;//15  
                      int  totalHours = 0 ;//
                      for(int i = 0 ; i < piles.length ; i++)totalHours = totalHours +  (piles[i] + Mid - 1) ~/  Mid;//8     
                      if(totalHours <= h){
                          Rigth = Mid - 1 ;//3
                          anc = Mid.toInt();//8 
                      }
                      else if (totalHours > h)Left = Mid + 1 ;//4 
                }
            }
            return anc ;
      }
}
void main(){
      Solution ob1 = Solution();
      List<int>piles  = [30,11,23,4,20] ;//[4 , 11 , 20 , 23 , 30]          h = 6                         ,                        k = 12             1    ,   30 
      int h = 6 ;
      print(ob1.minEatingSpeed(piles, h));
}