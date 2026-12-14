class Solution {
public:
    vector<string> findWords(vector<string>& words) {
        vector<string> rows={"qwertyuiop","asdfghjkl","zxcvbnm"};
        vector<string> ans;
        for(auto word:words){
            string s=word;
            for(char &c:s) c=tolower(c);
            for(auto row:rows){
                bool valid=true;
                for(char c:s){
                    if(row.find(c)==string::npos){
                        valid=false;
                        break;
                    }
                }
                if(valid){
                    ans.push_back(word);
                    break;
                }
            }
        }
        return ans;
    }
};