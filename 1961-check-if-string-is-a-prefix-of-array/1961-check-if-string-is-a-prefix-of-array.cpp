class Solution {
public:
    bool isPrefixString(string s, vector<string>& words) {
        string str="";
        for(string c:words){
            str+=c;
            if(s==str) return true;
        }
        return false;
    }
};