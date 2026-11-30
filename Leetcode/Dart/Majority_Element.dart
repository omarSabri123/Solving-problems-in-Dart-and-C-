int majorityElement(List<int>nums){
    int val = 0 ;
    int count = 0 ;
    for(int i = 0 ; i < nums.length ; i++){
          if(count == 0)val = nums[i];
          if(nums[i] == val)count++;
          else count -- ;
          
    }
    return  val ;
}
void main(){
    List<int>nums = [1,2,100,100,100];
    print(majorityElement(nums));
}