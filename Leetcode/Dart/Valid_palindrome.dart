bool isPalindrome(String s) {
        String s3 = '';
        int count = 0 ;
        s3 = s.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '').toLowerCase();
        for(int j = s3.length - 1 ; j >= 0  ; j--){
            if(s3[count] != s3[j])return false;
            if(j == count)break ;
            count++;//1
        }
        return true ;
}
void main(){
    String s = "A man, a plan, a canal: Panama";//raceacar
    print(isPalindrome(s));
}