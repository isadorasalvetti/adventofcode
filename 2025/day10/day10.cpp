#include <set>
#include <cstdlib>
#include <iostream>
#include <sstream>
#include <fstream>
#include <string>
#include <vector>
#include <cassert>
#include <regex>
#include <cstdint>
#include <numeric>
#include <deque>
#include"z3++.h"

using namespace std;

int pressButtons(string currState, vector<vector<int>> &candidates, int count=0) {
    deque<pair<string, vector<vector<int>>>> todo;
    for (auto candidate: candidates) todo.push_back({currState, {candidate}});

    while (todo.size()!=0){
        vector<vector<int>> pushed = todo[0].second;
        auto pushing = pushed.back();
        currState = todo[0].first;
        todo.pop_front();

        for (auto pos: pushing){
            if (currState[pos] == '#') currState[pos] = '.';
            else currState[pos] = '#';
        }

        //cout << currState << " " << pushed.size() << endl;
        if (currState.find("#") == string::npos) return pushed.size();
        //for (auto t: todo) cout << t.second.size() << " ";
        //cout << endl;
        
        for (auto candidate: candidates){
            if(find(pushed.begin(), pushed.end(), candidate) != pushed.end()) continue;
            auto d = todo[0].second;
            d.push_back(candidate);
            todo.push_back({currState, d});
        }
        
    }
    
    return 999999;    
}
    

int solvep1(vector<string> &lights, vector<vector<vector<int>>> &schematics){
    int acc = 0;
    int idx = 0;
    for (auto light: lights){
        vector<vector<int>> sch = schematics[idx];
        int presses = pressButtons(light, sch);
        cout << light << " " << presses << endl;
        acc += presses;
        idx++;
    }
    return acc;
}

int solvep2(vector<vector<int>> &joltage, vector<vector<vector<int>>> &schematics){
    // (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}
    int idx = 0;
    int acc = 0;
    for (auto jolt: joltage){
        auto schemes = schematics[idx];
        vector<vector<int>> affected_by;
        affected_by.resize(jolt.size());
        for (int i=0; i < schemes.size(); i++) {
            for (auto b:schemes[i]) affected_by[b].push_back(i);
        }
        
        z3::context c;
        z3::optimize opt(c);
        z3::params p(c);
        z3::expr sum = c.int_val(0);
        
        p.set("priority",c.str_symbol("pareto"));
        opt.set(p);

        vector<z3::expr> vars;
        for (int i=0; i < schemes.size(); i++) {
            vars.push_back(c.int_const(("x"+to_string(i)).c_str()));
        };
        //for (auto v: vars) cout << v << ", ";
        //cout << endl;

        for (int i=0; i < jolt.size(); i++){
            sum = c.int_val(0);
            for (auto x: affected_by[i]) sum = sum + (vars[x]);
            opt.add(sum == jolt[i]);
            //cout << sum << " = " << jolt[i] <<" / ";
        }
        //cout << endl;

        sum = c.int_val(0);
        for (auto v: vars) {
            opt.add(v >= 0);
            sum = sum + v;
        }
        //cout << "Minimizing " << sum << endl;
        z3::optimize::handle h0 = opt.minimize(sum);
        //cout << "ass1: " << opt.assertions() << endl;
        //z3::optimize::handle h1 = opt.minimize(vars[0]);
        //z3::optimize::handle h2 = opt.minimize(vars[1]);

        if (z3::sat == opt.check()) {
            acc += opt.lower(h0).get_numeral_int();
            cout << idx << ": " << opt.lower(h0) << endl;
        }
        idx ++;
    }
    return acc;

    z3::context c;
    z3::optimize opt(c);
    z3::params p(c);
    p.set("priority",c.str_symbol("pareto"));
    opt.set(p);

    z3::expr x0 = c.int_const("x0");
    z3::expr x1 = c.int_const("x1");
    z3::expr x2 = c.int_const("x2");
    z3::expr x3 = c.int_const("x3");
    z3::expr x4 = c.int_const("x4");
    z3::expr x5 = c.int_const("x5");

    z3::expr sum = c.int_val(0);
    sum = sum + x5;
    sum = sum + x4;
    opt.add(sum == 3); //0
    opt.add(x1 + x5 == 5); //1
    opt.add(x2 + x3 + x4 == 4); //2
    opt.add(x0 + x1 + x3 == 7); //3

    opt.add(x0 >= 0);
    opt.add(x1 >= 0);
    opt.add(x2 >= 0);
    opt.add(x3 >= 0);
    opt.add(x4 >= 0);
    opt.add(x5 >= 0);

    sum = c.int_val(0);
    sum = sum + x0;
    sum = sum + x1;
    sum = sum + x2;
    sum = sum + x3;
    sum = sum + x4;
    sum = sum + x5;
    z3::optimize::handle h0 = opt.minimize(sum);
    //cout << "ass2: " << opt.assertions() << endl;

    if (z3::sat == opt.check()) {
        cout << x1 << ": " << opt.lower(h0) << endl;
    }

    return 0;
}


int main() {
    ifstream input;
    cout << "Day 10:" << "\n";

    input.open("input.txt");
    assert(input.is_open());

    vector<string> lights;
    vector<vector<vector<int>>> schematics;
    vector<vector<int>> joltage;
    
    int num;
    string l;
    char comma;
    char border;

    for(string line; getline( input, line );) {
        vector<string> parts;
        string light = line.substr(line.find("[")+1, line.find("]")-1);
        lights.push_back(light);
        line.erase(0, light.size()+3);

        auto pos = line.find(" ");
        while (pos != string::npos) {
            auto p = line.substr(0, pos);
            parts.push_back(p.substr(p.find("(")+1, p.find(")")-1));
            line.erase(0, p.size()+1);
            pos = line.find(" ");
        }
        
        vector<vector<int>> schs; 
        for (string p: parts){
            vector<int> sch;
            stringstream pi(p);
            while(pi >> num) {
                sch.push_back(num);
                pi >> comma;
            }
            schs.push_back(sch);
        }
        schematics.push_back(schs);

        vector<int> sch;
        stringstream pi(line.substr(line.find("{")+1, line.find("}")-1));
        while(pi >> num) {
            sch.push_back(num);
            pi >> comma;
        }
        joltage.push_back(sch);

    }
    input.close();

    //cout << solvep1(lights, schematics);
    cout << solvep2(joltage, schematics);
    // for (auto light: lights){cout << light << ", ";}; cout << endl;
    // for (auto sch: schematics){cout << "- "; for (auto num: sch) cout << num << ",";}; cout << endl;
    // for (auto sch: joltage){cout << "- "; for (auto num: sch) cout << num << ",";}; cout << endl;
    return 0;
}