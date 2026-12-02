List<int>runningSum(List<int>nums){
        int sum = nums[0];//3
        nums[0] = sum ;//3
        for(int i = 1 ; i < nums.length;i++){
                  sum+=nums[i];//6
                  nums[i]  = sum;//3,4,6,16
        }
        return nums ;
}
void main(){
  List<int>nums = [3,1,2,10,1];
  print(runningSum(nums));
}