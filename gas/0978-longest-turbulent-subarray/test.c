#include "test_util.h"

int maxTurbulenceSize(int *arr, int arrSize);

int main(void)
{
    int a[] = {9, 4, 2, 10, 7, 8, 8, 1, 9};
    CHECK_EQ_INT(maxTurbulenceSize(a, 9), 5);
    int b[] = {4, 8, 12, 16};
    CHECK_EQ_INT(maxTurbulenceSize(b, 4), 2);
    int c[] = {100};
    CHECK_EQ_INT(maxTurbulenceSize(c, 1), 1);
    puts("978. Longest Turbulent Subarray: OK");
    return 0;
}