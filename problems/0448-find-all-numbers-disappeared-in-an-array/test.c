#include "leetcode.h"
#include "test_util.h"

static void check_case(int *nums, int n, int *expected, int expected_n)
{
    int return_size = -1;
    int *result = findDisappearedNumbers(nums, n, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int a1[] = {4, 3, 2, 7, 8, 2, 3, 1};
    int e1[] = {5, 6};
    check_case(a1, 8, e1, 2);

    int a2[] = {1, 1};
    int e2[] = {2};
    check_case(a2, 2, e2, 1);

    int a3[] = {1, 2, 3};
    int e3[] = {0};
    check_case(a3, 3, e3, 0);

    int a4[] = {2, 2};
    int e4[] = {1};
    check_case(a4, 2, e4, 1);

    puts("448. Find All Numbers Disappeared in an Array: OK");
    return 0;
}
