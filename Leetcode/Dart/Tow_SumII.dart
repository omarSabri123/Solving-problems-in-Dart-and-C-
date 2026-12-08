class Solution{
    List<int>twoSum(List<int> numbers, int target){
            int Right = numbers.length  - 1;
            int left = 0 ;
            while(true){
                if(numbers[left] + numbers[Right] == target)return [left+1 , Right+1];
                else {
                  if(numbers[left] + numbers[Right] > target )Right -- ;
                  else left ++ ;
                }
            }
    }
}
void main(){
    Solution ob1 = Solution();
    List<int>numbers = [-1 , 0];
    int target = -1 ;
    print(ob1.twoSum(numbers, target));
}