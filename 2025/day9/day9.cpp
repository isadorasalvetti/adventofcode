#include <map>
#include <set>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
#include <cassert>
#include <algorithm>

using namespace std;


struct Point {
    long long x;
    long long y;

    bool operator<(const Point& other) const {
        return (x < other.x) || (x == other.x && y < other.y);
    }

    bool operator==(const Point& other) const{
        return (x == other.x && y == other.y);
    }
};

long long solvep1(vector<Point> reds){
    long long biggest = 0;

    for (int i =0; i< reds.size(); i++){
        for (int  j=i+1; j< reds.size(); j++){
            long long size = (abs((reds[j].x - reds[i].x))+1) * (abs((reds[j].y - reds[i].y))+1);
            if (size > biggest) {
                //cout << reds[i].x << ", " << reds[i].y << " " << reds[j].x << ", " << reds[j].y << endl;
                biggest = size;
            }
        }
    }

    return biggest;
}

int isOutside(Point p, vector<pair<Point, Point>> &lines, bool inLineResult = 0){     
    int intersections = 0;
    for (auto line: lines){
        if (line.first.y == line.second.y){
            int mx = max(line.first.x, line.second.x);
            int mnx = min(line.first.x, line.second.x);    
            if (p.y == line.first.y && p.x <= mx && p.x >= mnx) return inLineResult;
        }
        int mxy = max(line.first.y, line.second.y);
        int mny = min(line.first.y, line.second.y)-1;
        if (p.y <= mxy && p.y >= mny && p.x > line.first.x) {
            intersections ++;
        }
    }
    return (intersections % 2 == 0);
}

vector<pair<Point, Point>> getSusLines(vector<pair<Point, Point>> &lines){
    vector<pair<Point, Point>> susLines;
    for (auto l: lines){
        if (abs(l.first.x - l.second.x) + abs(l.first.y - l.second.y) > 10000){
            susLines.push_back(l);
            //cout << "Sus line: (" << l.first.x << ", " << l.first.y << ") - (" << l.second.x << ", " << l.second.y << ")" << endl;
        }
    }
    return susLines;
}

bool crossesLine1(pair<Point, Point> l, vector<pair<Point, Point>> &lines){
    if (l.first.x == l.second.x){
        int intersections = 0;
        float lmny = min(l.first.y, l.second.y);
        float lmxy = max(l.first.y, l.second.y);
        for (auto sl: lines){
            if (sl.first.y == sl.second.y){
                int dir = sl.second.x - sl.first.x;
                float to_add = 0.5;
                if (dir < 0) to_add *= -1;
                float smxx = max(sl.first.x, sl.second.x) + to_add;
                float smnx = min(sl.first.x, sl.second.x) - to_add;
                if (l.first.x < smxx && l.first.x > smnx && lmny <= sl.first.y && lmxy >= sl.first.y) {
                    //cout << "Removed x (" << l.first.x << ", " << l.first.y << ") - (" << l.second.x << ", " << l.second.y << ") because (" << sl.first.x << ", " << sl.first.y << ") - (" << sl.second.x << ", " << sl.second.y << ")" << endl;
                    intersections ++;
                    if (intersections > 0) return true;
                }
            }
        }
        return false;
    }
    int intersections = 0;
    float lmny = min(l.first.x, l.second.x);
    float lmxy = max(l.first.x, l.second.x);
    for (auto sl: lines){
        if (sl.first.x == sl.second.x){
            int dir = sl.second.x - sl.first.x;
            float to_add = 0.5;
            if (dir > 0) to_add *= -1;
            int smxx = max(sl.first.y, sl.second.y) + to_add;
            int smnx = min(sl.first.y, sl.second.y) - to_add;
            if (l.first.y < smxx && l.first.y > smnx && lmny <= sl.first.x && lmxy >= sl.first.x) {
                //cout << "Removed y (" << l.first.x << ", " << l.first.y << ") - (" << l.second.x << ", " << l.second.y << ") because (" << sl.first.x << ", " << sl.first.y << ") - (" << sl.second.x << ", " << sl.second.y << ")" << endl;
                intersections ++;
                if (intersections > 0) return true;
            }
        }
    }
    return false;
}

bool crossesLine(vector<pair<Point, Point>> square, vector<pair<Point, Point>> &lines){
    for (auto tl: lines){
        if (!isOutside(tl.first, square, 2) || !isOutside(tl.second, square, 2)) {
            cout << "Square " << square[0].first.x << "," << square[0].first.y << "-" << square[2].first.x << "," << square[2].first.y << endl; 
            cout << "Failed on: " << tl.first.x << "," << tl.first.y << endl; 
            cout << "Failed on: " << tl.second.x << "," << tl.second.y << endl; 
            return true;
        }
        cout << "Square " << square[0].first.x << "," << square[0].first.y << "-" << square[2].first.x << "," << square[2].first.y << endl; 
        cout << tl.first.x << "," << tl.first.y << " , " << tl.second.x << "," << tl.second.y << "," << isOutside(tl.first, square, true) << isOutside(tl.second, square, true)<< endl; 
    }
    return false;
}

long long solvep2(vector<Point> reds){
    long long biggest = 20;
    vector<pair<Point, Point>> lines;
    set<Point> pointsSet(reds.begin(), reds.end());
    
    for (int i=0; i< reds.size()-1; i++){
        lines.push_back({reds[i], reds[i+1]});       
    }
    lines.push_back({reds[size(reds)-1], reds[0]});

    //auto susLines = getSusLines(lines);

    for (int i =0; i< reds.size(); i++){
        for (int  j=i+1; j< reds.size(); j++){
            long long size = (abs((reds[j].x - reds[i].x))+1) * (abs((reds[j].y - reds[i].y))+1);

            if (size > biggest) {
                Point c1 = reds[i];
                Point c3 = reds[j];
                Point c2 = {reds[i].x, reds[j].y};
                Point c4 = {reds[j].x, reds[i].y};
                
                cout << "Checking corners ------ (" << reds[i].x << ", " << reds[i].y << ") (" << reds[j].x << ", " << reds[j].y  << ") " << size << endl;
                if (isOutside(c2, lines)) continue;
                if (isOutside(c4, lines)) continue;

                cout << "Checking line crosses ------ (" << reds[i].x << ", " << reds[i].y << ") (" << reds[j].x << ", " << reds[j].y  << ") " << size << endl;
                if (crossesLine({{c1, c2}, {c2, c3}, {c3, c4}, {c4, c1}}, lines)) continue;

                cout << "FOUND ------ (" << reds[i].x << ", " << reds[i].y << ") (" << reds[j].x << ", " << reds[j].y  << ") " << size << endl;
                biggest = size;
            }
        }
    }

    return biggest;
}

int main() {
    cout << "Day 8:" << "\n";
    ifstream input;

    input.open("sample.txt");
    assert(input.is_open());

    vector<Point> reds;

    int x;
    int y;
    char comma;
    while(input >> x){
        input >> comma;
        input >> y;
        reds.push_back({x, y});
    }

    cout << solvep2(reds);

    return 0;
}