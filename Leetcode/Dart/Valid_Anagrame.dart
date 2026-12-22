import 'dart:math';
bool isAnagram(String s , String t){
      if(s.length != t.length)return false ; 
      List<int>list = List.filled(26,0);
      for(int i = 0 ; i <s.length ; i++){
            int number = s.codeUnitAt(i) - 97 ;
            list[number]++;
            int number1 = t.codeUnitAt(i) - 97 ;
            list[number1]--;
      }
      for(int i = 0 ; i < list.length;i++)if(list[i] != 0)return false ;
      return true ;
}
void main(){
      String s = "anagram";
      String t = "nagaram";
      print(isAnagram(s, t));
}