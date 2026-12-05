List<int>productExceptSelf(List<int> nums){
        List<int>list1 = [];
        int fec = 1 ;
        for(int i = 0 ; i < nums.length;i++){
            if(i == 0)list1.add(nums[i]);
            else {
                fec*=nums[i-1];
                list1.add(fec);
            }
        }//12,16,24,48,24
        fec = 1 ;
        for(int j = nums.length - 1 ;j  >= 0 ; j --){
            if( j == nums.length - 1)continue ;
            else {
                fec*=nums[j+1];
                list1[j] = fec*list1[j] ;
            }
        }
      return list1;
}
void main(){
    List<int>nums = [4,3,2,1,2];
    print(productExceptSelf(nums));
}