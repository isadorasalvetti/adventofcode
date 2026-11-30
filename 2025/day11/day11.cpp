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

struct Step {
    string head;
    set<string> visited;
};

long long waysBetween1(string start, string end, map<string, vector<string>> &connections) {
    map<string, long long> visited;
    deque<string> partials_heads;
    partials_heads.push_back(start);
    visited[start] = 1;
    
    while(partials_heads.size() > 0){
        auto curr = partials_heads.front();
        partials_heads.pop_front();

        if (curr == end) break;

        for (auto conn: connections[curr]) {
            if (visited[conn] == 0) partials_heads.push_back(conn);
            visited[conn] += visited[curr];
        }
    }
    //cout << visited.size() << " of " <<  connections.size() << endl;
    return visited[end];
}

long long waysBetween(string start, string end, map<string, vector<string>> &connections, map<pair<string, string>, long long> &memo) {
    if (memo.find({start, end}) != memo.end()) {
        return memo[{start, end}];
    }
    //cout << "seen new: " << start << " " << end << endl;
    for (auto conn: connections[start]){
        memo[{start, end}] += waysBetween(conn, end, connections, memo);
    }
    return memo[{start, end}];
}

void solve(map<string, vector<string>> connections) {
    map<pair<string, string>, long long> memo;
    memo[{"out", "out"}] = 1;
    memo[{"fft", "fft"}] = 1;
    memo[{"dac", "dac"}] = 1;
    long long p1 = waysBetween("you", "out", connections, memo);
    cout << "P1: " << p1 << endl;
    long long a = waysBetween("svr", "fft", connections, memo);
    cout << a << ", ";
    long long b = waysBetween("fft", "dac", connections, memo);
    cout << b << ", ";
    long long c = waysBetween("dac", "out", connections, memo);
    cout << c << endl;

    cout << "P2: " << a*b*c << endl;

}


int main() {
    ifstream input;
    cout << "Day 11:" << "\n";

    input.open("input.txt");
    assert(input.is_open());

    map<string, vector<string>> connections;
    
    string pc;
    string curr_pc;
    vector<string> pc_connections;
    

    input >> pc;
    pc.pop_back();
    curr_pc = pc;
    while(input >> pc) {
        if (pc.back() == ':'){
            connections[curr_pc] = pc_connections;
            pc.pop_back();
            curr_pc = pc;
            pc_connections.clear();
        } else {
            pc_connections.push_back(pc);
        }
    }
    connections[curr_pc] = pc_connections;

    // for(const auto& elem: connections) cout << elem.first << " " << elem.second[0] << "\n";
    input.close();
    solve(connections);
    return 0;
}