class Solution {
public:
    string trafficSignal(int timer) {
        switch(timer){
            case 0:
                return "Green";
            case 30:
                return "Orange";
        }
        if(timer<=90 && timer>30) return "Red";
        else return "Invalid";
    }
};