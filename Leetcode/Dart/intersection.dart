List<int> intersection(List<int>nums1 , List<int>nums2){
        return nums1.toSet().intersection(nums2.toSet()).toList();
}
void main(){
    List<int>nums1 = [1,2,2,1];//1,2
    List<int>nums2 = [2,2];//
    print(intersection(nums1, nums2));
}