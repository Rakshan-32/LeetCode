class Solution {
public:
    int secondHighest(string s) {
        vector<int> ans;
        for(char c:s){
            if(isdigit(c)) ans.push_back(c-'0');
        }
        int n=ans.size();
        int mx=INT_MIN, smx=INT_MIN;
        for(int i=0;i<n;i++){
            if(mx<ans[i]){
                smx=mx;
                mx=ans[i];
            }
            else if(smx<ans[i] && ans[i]!=mx) smx=ans[i];
        }
        return (smx==INT_MIN? -1:smx); 
    }
};