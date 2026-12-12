#include "test_util.h"

long long numberOfSubarrays(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 4, 3, 3, 2};
    CHECK_EQ_INT(numberOfSubarrays(a1, 5), 6);

    int a2[] = {1, 2, 1, 2, 1};
    CHECK_EQ_INT(numberOfSubarrays(a2, 5), 6);

    int a3[] = {3, 3, 3};
    CHECK_EQ_INT(numberOfSubarrays(a3, 3), 6);

    int a4[] = {1};
    CHECK_EQ_INT(numberOfSubarrays(a4, 1), 1);

    puts("3113. Find the Number of Subarrays Where Boundary Elements Are Maximum: OK");
    return 0;
}
