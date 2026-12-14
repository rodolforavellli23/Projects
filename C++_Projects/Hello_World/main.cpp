#include <iostream>
#include <string>

using namespace std;

string pad(int size, char my_char) {
	string output = "";

	for (int i = 0; i < size; i++) {
		output += my_char;
	}

	return output;
}

string version(int a){
    string b = "";
    switch(a){
	    case 202400L:
		    b = "C++26 (experimental)";
		    break;
	    case 202302L:
		    b = "C++23";
		    break;
	    case 202002L:
		    b = "C++20";
		    break;
	    case 201703L:
		    b = "C++17";
		    break;
	    case 201402L:
		    b = "C++14";
		    break;
	    case 201103L:
		    b = "C++11";
		    break;
	    case 199711L:
		    b = "C++98";
		    break;
	    default:
		    b = "pre-standard C++";
    }
    return b;
}

int main(void) {

    string this_pad = pad(4, ' ');

    cout << "\n" << this_pad << "Hello World! From version " << version(__cplusplus) << ".\n\n";

    return 0;
}
