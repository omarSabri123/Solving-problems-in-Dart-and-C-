#include<iostream>
#include<vector>
#include<utility>
#include<unordered_map>
using namespace std ;
vector<int>twoSum(vector<int>nums , int target){
        unordered_map<int , int> Map;
        for(int i = 0 ; i < nums.size() ; i++){
            int com = target - nums.at(i) ;//3
            if(Map.count(com))return {i , Map[com]} ;
            Map[nums.at(i)] = i ;//{3 : 0}
        }
        return {};
}
int main(){
        vector<int>nums = {3,3} ;
        int target = 6 ;
        vector<int>rus = twoSum(nums , target);
        for(int n : rus)cout << n << " ";
        return 0 ;
        // unordered_map<int , int> Map;
        // for(int i = 0 ; i < Vector.size() ; i++)Map[Vector.at(i)] = i ;
        // for(auto Pair : Map){
        //     cout << Pair.first << " " ;
        //     cout << Pair.second  ;
        //     cout << endl;
        // } 
        // for(int i = 0 ; i < Vector.size() ; i++){
        //     int com = target - Vector.at(i) ;
        //     if(Map.count(com) && Map[com] != i){
        //         cout << {i , Map[com]};
        //     }
        // }
}