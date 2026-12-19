class Solution {
    public boolean isPrefixString(String s, String[] words) {
        String check = "" ;
        for(String word : words){
            check += word;

            if(check.equals(s)){
                return true;
            }
            if(check.length() > s.length()){
                return false ;
            }
        }       
        return false;
    }
}