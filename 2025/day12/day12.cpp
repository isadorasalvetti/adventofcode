#include <set>
#include <deque>
#include <map>
#include <cstdlib>
#include <iostream>
#include <sstream>
#include <fstream>
#include <string>
#include <vector>
#include <cassert>
#include <cstdint>

using namespace std;

struct Pos {
    int x;
    int y;

    bool operator<(const Pos& other) const {
        return (x < other.x) || (x == other.x && y < other.y);
    }

    bool operator==(const Pos& other) const{
        return (x == other.x && y == other.y);
    }
};

struct Region {
    int x;
    int y;
    vector<int> presents;
};

ostream& operator << (std::ostream& os, const Region& p) {
    os << "Size {" << p.x << "x" << p.y << "} | ";
    for (auto pc: p.presents) cout << pc << ", ";
    return os; // Return the stream to allow chaining
}

ostream& operator << (std::ostream& os, const Pos& p) {
    cout << p.x << ", " << p.y;
    return os; // Return the stream to allow chaining
}

ostream& operator << (std::ostream& os, const set<Pos>& p) {
    for (auto pc: p) cout << "(" << pc << ") ";
    return os; // Return the stream to allow chaining
}

void solve(vector<set<Pos>> presents, vector<Region> areas){
    int counter = 0;
    for (auto a: areas){
        int present_size = 0;
        int area_size = a.x * a.y;
        for (auto pc: a.presents) {
            present_size += pc*8;
        }
        //cout << area_size << ": " << present_size << endl;
        if (present_size < area_size) counter ++; 
    }
    cout << "p1: " << counter;
}

int main() {
    ifstream input;
    cout << "Day 11:" << "\n";

    input.open("input.txt");
    assert(input.is_open());

    vector<set<Pos>> presents;
    vector<Region> areas;
    presents.resize(6);    
    int num;
    char c;

    for (int i=0; i < 6; i++) {
        input >> num;
        input >> c;
        for (int y=0; y < 3; y++) 
            for (int x=0; x < 3; x++){
                input >> c;
                if (c == '#') presents[num].insert({y, x});
            }
    }

    int num2;
    int np;
    while (input >> num) {
        input >> c;
        input >> num2;
        input >> c;
        vector<int> pnums;
        for (int i=0; i<6; i++) {
            input >> np;
            pnums.push_back(np);
        }
        areas.push_back({num, num2, pnums});
    }

    input.close();
    
    //for(const auto& elem: presents) cout << elem << endl;
    //for(const auto& elem: areas){ cout << elem << endl;}
    
    solve(presents, areas);
    return 0;
}