class Solution {
    int searchInsert(List<int> nums, int target){
          int Right = nums.length - 1 ;
          int Left = 0 ;
          int Mid = 0 ;
          while(Left <= Right){
              Mid = (Left + Right + 1) ~/ 2 ;//1 , 3
              if(target == nums[Mid])return Mid;
              else if(target > nums[Mid])Left = Mid + 1 ;//2 , 5
              else if(target < nums[Mid])Right = Mid - 1 ;//1 , 3
          }
          if(Left > Right)return Left ;
          return Right ;
    }
}
void main(){
    Solution ob1 = Solution();
    List<int>nums = [1,3,5,6];//14 , 10 
    int target = 7 ;
    print(ob1.searchInsert(nums, target));
}