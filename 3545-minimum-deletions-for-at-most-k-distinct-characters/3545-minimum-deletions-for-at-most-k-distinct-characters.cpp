class Solution {
public:
    int minDeletion(string s, int k) {
        unordered_map<char,int> mp;
        for(char c:s) mp[c]++;
        if(k>=mp.size()) return 0;
        vector<int> ans;
        for(auto [x,y]:mp){
            ans.push_back(y);
        }
        sort(ans.begin(),ans.end());
        int res=0;
        for(int i=0;i<ans.size()-k;i++) res+=ans[i];
        return res;
    }
};