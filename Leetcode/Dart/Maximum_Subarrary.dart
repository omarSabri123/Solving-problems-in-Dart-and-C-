int maxSubArray(List<int>nums){
    int Maxcurr = 0 ;
    int Max = -9223372036854775808 ;
    for(int i = 0 ; i < nums.length ;i++){
            Maxcurr+=nums[i];//-1
            if(Maxcurr > Max)Max = Maxcurr ;//1
            if(Maxcurr < 0) Maxcurr  =  0 ;//0
    }
    return Max ;
}
void main(){
    List<int>nums = [-1];
    print(maxSubArray(nums));
}