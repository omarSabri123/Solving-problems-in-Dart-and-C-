class Solution{
    int maxArea(List<int>height){
        int right = height.length - 1 ;
        int left = 0 ;
        int Max = 0 ;
        int count = 0 ;
        for(int i = 0 ; i < height.length ; i++){
              int index = right - left ; // 8 - 0 , 6
              if(height[left] < height[right]){
                  count = index * height[left] ;//8
                  if(count > Max)Max = count ;
                  left++;//1
              }else{
                  count = index * height[right] ;//18
                  if(count > Max)Max = count ;//49
                  right --;//6
              }
        }
        return Max ;
    }
}
void main (){
      Solution ob1 = Solution() ;
      List<int>height  = [1,8,6,2,5,4,8,3,7] ;
      print(ob1.maxArea(height));
}