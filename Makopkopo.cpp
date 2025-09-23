#include <iostream>

using namespace std;

int main()
{
    int numLiters;
    int remainder;
    cout << "Enter the liters to be converted: ";
    cin>>numLiters;
    cout<<"Number of Makokopo: "<<(numLiters/20)<<endl;
    remainder=numLiters%20;
    cout<<"The remaining Makopokopo(Liters): "<<remainder<<endl;
    return 0;
}
