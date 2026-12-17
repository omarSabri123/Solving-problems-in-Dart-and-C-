class Solution {
  int search(List<int> nums, int target) {
        int Right = nums.length  - 1 ; 
        int Left = 0 ;
        int Mid = 0 ;
        while(Left <= Right){
            Mid = (Left + Right + 1) ~/ 2 ;
            if(target == nums[Mid])return Mid ;
            else if(target > nums[Mid]){
                Left = Mid + 1 ;
            }else if(target < nums[Mid]){
                Right = Mid - 1 ;
            }
        }
        return -1;
  }
}
void main (){
      Solution ob1  = Solution();
      List<int>nums = [-1,0,3,5,9,12];
      int target = 2 ;
      print(ob1.search(nums, target));
}