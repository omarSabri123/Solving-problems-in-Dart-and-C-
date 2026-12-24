#include<iostream>
using namespace std ;
int Stack[10000] ;
int Stack1[10000] ;
int Top1 = -1 ;
int Top = -1 ;
int Man = MAX_PATH;
class MinStack{
    public:
    MinStack() {
        
    }
    
    void push(int value) {
        Top++;
        Stack[Top] = value ;
        if(Top1 == -1){
            Top1++;
            Stack1[Top1] = value ;
        }else {
            if(Stack[Top] <= Stack1[Top1]){
                Top1++ ;
                Stack1[Top1] = value ;
            }
        }
    }
    void pop() {
        if(Stack[Top] == Stack1[Top1]){
            Top1-- ;
        }
        Top--;
    }
    int top() {
        return Stack[Top];
    }
    int getMin() {
        return Stack1[Top1];
    }
};
int main(){
    MinStack ob1 =  MinStack() ;
    ob1.push(-1);
    cout << ob1.top() << endl;
    cout << ob1.getMin() << endl ;
    
}