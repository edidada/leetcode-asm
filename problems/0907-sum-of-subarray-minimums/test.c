#include "test_util.h"

int sumSubarrayMins(int *arr, int arrSize);

int main(void)
{
    int a[] = {3, 1, 2, 4};
    CHECK_EQ_INT(sumSubarrayMins(a, 4), 17);
    int b[] = {11, 81, 94, 43, 3};
    CHECK_EQ_INT(sumSubarrayMins(b, 5), 444);
    int c[] = {1, 1};
    CHECK_EQ_INT(sumSubarrayMins(c, 2), 3);
    puts("907. Sum of Subarray Minimums: OK");
    return 0;
}