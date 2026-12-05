#include "leetcode.h"
#include "test_util.h"

static void check_case(int *nums, int n, int *expected)
{
    int return_size = -1;
    int *result = runningSum(nums, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    int e1[] = {1, 3, 6, 10};
    check_case(a1, 4, e1);

    int a2[] = {1, 1, 1, 1, 1};
    int e2[] = {1, 2, 3, 4, 5};
    check_case(a2, 5, e2);

    int a3[] = {3};
    int e3[] = {3};
    check_case(a3, 1, e3);

    int a4[] = {1, 2};
    int e4[] = {1, 3};
    check_case(a4, 2, e4);

    int a5[] = {-1, 2, -3};
    int e5[] = {-1, 1, -2};
    check_case(a5, 3, e5);

    puts("1480. Running Sum of 1d Array: OK");
    return 0;
}
