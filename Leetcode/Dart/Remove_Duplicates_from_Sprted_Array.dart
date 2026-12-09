class Solution {
      int removeDuplicates (List<int> nums){
            int index = 1 ; 
            int count = nums[0] ;//0
            for(int i = 1 ; i < nums.length ; i++){
                if(nums[i] != count){
                    nums[index] = nums[i];
                    index++;//2
                    count = nums[i];//4
                }
            }
            return index ;
      }
}
void main (){
    List<int>nums = [0,0,1];//0,1,1 
    Solution ob1 = Solution();
    print(ob1.removeDuplicates(nums));
}