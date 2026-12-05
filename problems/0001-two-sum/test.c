#include "leetcode.h"
#include "test_util.h"

static void check_case(int *nums, int n, int target)
{
    int return_size = -1;
    int *result = twoSum(nums, n, target, &return_size);
    CHECK_EQ_INT(return_size, 2);
    CHECK(result != NULL);
    CHECK(result[0] != result[1]);
    CHECK(result[0] >= 0 && result[0] < n);
    CHECK(result[1] >= 0 && result[1] < n);
    CHECK_EQ_INT(nums[result[0]] + nums[result[1]], target);
}

int main(void)
{
    int a1[] = {2, 7, 11, 15};
    check_case(a1, 4, 9);

    int a2[] = {3, 2, 4};
    check_case(a2, 3, 6);

    int a3[] = {3, 3};
    check_case(a3, 2, 6);

    int a4[] = {-1, -2, -3, -4, -5};
    check_case(a4, 5, -8);

    int a5[] = {0, 4, 3, 0};
    check_case(a5, 4, 0);

    puts("1. Two Sum: OK");
    return 0;
}
