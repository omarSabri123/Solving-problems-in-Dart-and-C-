List<int>twoSum(List<int>nums ,int target) {
        Map<int , int>map = {};
        for(int i = 0 ; i < nums.length ; i++){
            int com = target - nums[i] ;
            if(map.containsKey(com))return [i , map[com]!];
            map[nums[i]] = i ;
        }
        return [];
}
void main(){
      List<int>nums = [3,3];
      int target = 6 ;
      print(twoSum(nums, target));
}