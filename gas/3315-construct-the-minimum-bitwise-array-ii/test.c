#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *minBitwiseArray(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, const int *expected)
{
    int return_size = -1;
    int *result = minBitwiseArray(nums, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int a1[] = {2, 3, 5, 7};
    int e1[] = {-1, 1, 4, 3};
    check_case(a1, 4, e1);

    int a2[] = {11, 13, 31};
    int e2[] = {9, 12, 15};
    check_case(a2, 3, e2);

    int a3[] = {1000000007};
    int e3[] = {1000000003};
    check_case(a3, 1, e3);

    int a4[] = {3, 7, 15};
    int e4[] = {1, 3, 7};
    check_case(a4, 3, e4);

    puts("3315. Construct the Minimum Bitwise Array II: OK");
    return 0;
}
