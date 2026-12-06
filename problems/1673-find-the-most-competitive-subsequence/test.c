#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int *mostCompetitive(int *nums, int numsSize, int k, int *returnSize);

static void check_case(int *nums, int n, int k, int *expected)
{
    int return_size = -1;
    int *result = mostCompetitive(nums, n, k, &return_size);
    CHECK_EQ_INT(return_size, k);
    CHECK_INT_ARRAY(result, expected, k);
}

int main(void)
{
    int a1[] = {3, 5, 2, 6};
    int e1[] = {2, 6};
    check_case(a1, 4, 2, e1);

    int a2[] = {2, 4, 3, 3, 5, 4, 9, 6};
    int e2[] = {2, 3, 3, 4};
    check_case(a2, 8, 4, e2);

    int a3[] = {1, 2, 3, 4, 5};
    int e3[] = {1, 2, 3};
    check_case(a3, 5, 3, e3);

    int a4[] = {5, 4, 3, 2, 1};
    int e4[] = {1};
    check_case(a4, 5, 1, e4);

    puts("1673. Find the Most Competitive Subsequence: OK");
    return 0;
}
