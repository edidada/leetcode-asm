#include "leetcode.h"
#include "test_util.h"

static void check_case(int *nums, int n, int *expected)
{
    int return_size = -1;
    int *result = buildArray(nums, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int a1[] = {0, 2, 1, 5, 3, 4};
    int e1[] = {0, 1, 2, 4, 5, 3};
    check_case(a1, 6, e1);

    int a2[] = {5, 0, 1, 2, 3, 4};
    int e2[] = {4, 5, 0, 1, 2, 3};
    check_case(a2, 6, e2);

    int a3[] = {0};
    int e3[] = {0};
    check_case(a3, 1, e3);

    int a4[] = {1, 0};
    int e4[] = {0, 1};
    check_case(a4, 2, e4);

    puts("1920. Build Array from Permutation: OK");
    return 0;
}
