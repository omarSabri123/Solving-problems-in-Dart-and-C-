import 'dart:math';
class Solution{
    int minSubArrayLen(int target, List<int> nums){
        int Left = 0 ;
        int currsum = 0 ;
        int Min_length = nums.length + 1 ;
        for(int Right = 0 ; Right < nums.length ; Right++){
            currsum+=nums[Right];//9
            while(currsum >= target){
                int window_length = Right - Left + 1 ;//2
                Min_length = min(Min_length , window_length);//2
                currsum-=nums[Left];//5
                Left+=1;//3
            }
        }
        if(Min_length == nums.length + 1)return 0;
        else return Min_length;
    }
}
void main(){
    Solution ob1 = Solution();
    List<int>nums = [2,3,1,2,4,3];//
    int target =  6  ;
    print(ob1.minSubArrayLen(target, nums));
}