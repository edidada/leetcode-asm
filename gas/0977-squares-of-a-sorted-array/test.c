#include "leetcode.h"
#include "test_util.h"

static void check_case(int *nums, int n, int *expected)
{
    int return_size = -1;
    int *result = sortedSquares(nums, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int a1[] = {-4, -1, 0, 3, 10};
    int e1[] = {0, 1, 9, 16, 100};
    check_case(a1, 5, e1);

    int a2[] = {-7, -3, 2, 3, 11};
    int e2[] = {4, 9, 9, 49, 121};
    check_case(a2, 5, e2);

    int a3[] = {1};
    int e3[] = {1};
    check_case(a3, 1, e3);

    int a4[] = {0};
    int e4[] = {0};
    check_case(a4, 1, e4);

    int a5[] = {-5, -4, -3};
    int e5[] = {9, 16, 25};
    check_case(a5, 3, e5);

    int a6[] = {-10000, 10000};
    int e6[] = {100000000, 100000000};
    check_case(a6, 2, e6);

    puts("977. Squares of a Sorted Array: OK");
    return 0;
}
