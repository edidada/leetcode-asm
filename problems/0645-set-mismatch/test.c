#include "leetcode.h"
#include "test_util.h"

static void check_case(int *nums, int n, int dup, int missing)
{
    int return_size = -1;
    int *result = findErrorNums(nums, n, &return_size);
    CHECK_EQ_INT(return_size, 2);
    CHECK_EQ_INT(result[0], dup);
    CHECK_EQ_INT(result[1], missing);
}

int main(void)
{
    int a1[] = {1, 2, 2, 4};
    check_case(a1, 4, 2, 3);

    int a2[] = {1, 1};
    check_case(a2, 2, 1, 2);

    int a3[] = {2, 2};
    check_case(a3, 2, 2, 1);

    int a4[] = {3, 2, 3, 4, 6, 5};
    check_case(a4, 6, 3, 1);

    int a5[] = {1, 5, 3, 2, 2};
    check_case(a5, 5, 2, 4);

    puts("645. Set Mismatch: OK");
    return 0;
}
