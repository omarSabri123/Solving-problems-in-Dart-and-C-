int lengthOfLongestSubstring(String s){
        int count = 0 ;
        int left = 0 ;
        Set<String>set = {};
        for(int i = 0 ; i < s.length ; i++){
            if(set.add(s[i]));//3 wke 
            else {
                while(!set.add(s[i])){
                    set.remove(s[left]);// w
                    left++;//2
                }
            }
            if(set.length > count)count = set.length ;//2
        }
        return count ;
}
void main(){
            String s = "pwwkew";
            print(lengthOfLongestSubstring(s));
}