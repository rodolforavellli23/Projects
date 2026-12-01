#include <stdio.h>
#include <stdlib.h>
#include <float.h>

// Random stuff I found on the internet, that were somewhat related to C


int main(void) {
	// Variables
	char* pad = "    ";
	int dig = 126;
	
	// Text Output
	printf("\n");
	printf("\n%sMax Float: %f", pad, FLT_MAX);
	printf("\n%sMax Double: %f", pad, DBL_MAX);
	printf("\n%sMax Long Double: %Lf", pad, LDBL_MAX);
	printf("\n%sMin Float: %.*f", pad, dig, FLT_MIN);
	printf("\n%sMin Double: %.*f", pad, dig * 8, DBL_MIN);
	printf("\n%sMin Long Double: %.*Lf", pad, dig * 16, LDBL_MIN);
	
	// End of Program
	printf("\n\n");
	return 0;
}
