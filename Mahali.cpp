#include <iostream>

using namespace std;

int main()
{
    int numMahali;
    const int requiredMahali=20;
    cout << "Enter the number of cattle: ";
    cin>>numMahali;
    if(numMahali<10)
        cout<<"Not enough for Bohali!"<<endl;
      else if(numMahali>=10 && numMahali<requiredMahali)
        cout<<"Small herd"<<endl;
    else
        cout<<"Wealthy cattle owner"<<endl;
    return 0;
}
