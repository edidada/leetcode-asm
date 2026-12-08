#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *gcdValues(int *nums, int numsSize, int *queries, int queriesSize,
               int *returnSize);

static void check_case(int *nums, int n, int *queries, int qn, const int *expected)
{
    int return_size = -1;
    int *result = gcdValues(nums, n, queries, qn, &return_size);
    CHECK_EQ_INT(return_size, qn);
    CHECK_INT_ARRAY(result, expected, qn);
}

int main(void)
{
    int a1[] = {2, 3, 4};
    int q1[] = {0, 2, 2};
    int e1[] = {1, 2, 2};
    check_case(a1, 3, q1, 3, e1);

    int a2[] = {4, 4, 2};
    int q2[] = {0, 2};
    int e2[] = {2, 4};
    check_case(a2, 3, q2, 2, e2);

    int a3[] = {1, 1, 1};
    int q3[] = {0, 1, 2};
    int e3[] = {1, 1, 1};
    check_case(a3, 3, q3, 3, e3);

    int a4[] = {6, 10, 15};
    int q4[] = {0, 1, 2};
    int e4[] = {2, 3, 5};
    check_case(a4, 3, q4, 3, e4);

    int a5[] = {8, 8, 8, 8};
    int q5[] = {5};
    int e5[] = {8};
    check_case(a5, 4, q5, 1, e5);

    puts("3312. Sorted GCD Pair Queries: OK");
    return 0;
}
