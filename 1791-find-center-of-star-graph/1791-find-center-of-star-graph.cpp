class Solution {
public:
    int findCenter(vector<vector<int>>& edges) {
        set<int> s;
        for(auto e:edges){
            int x=e[0], y=e[1];
            if(s.count(x)) return x;
            else s.insert(x);
            if(s.count(y)) return y;
            else s.insert(y);
        }
        return -1;
    }
};