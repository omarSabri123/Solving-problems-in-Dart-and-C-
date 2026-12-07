class Solution {
    void moveZeroes(List<int> nums){
        int count = 0  ;
        int f = 0 ;
        for(int i = 0 ; i < nums.length ; i++){
            if(nums[i] == 0)f++ ;//1 
            if(nums[i]!=0){
                if(f > 0){
                    nums[count] = nums[i];
                    nums[i] = 0 ;
                }
                count++;
            }
        }
        print(nums);
    }
}
void main(){
    List<int>nums = [1 , 0 , 0 , 3 , 4, 0 , 12];
    Solution ob1 = Solution();
    ob1.moveZeroes(nums);
}