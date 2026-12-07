#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *resultArray(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, const int *expected)
{
    int return_size = -1;
    int *res = resultArray(nums, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK(res != NULL);
    CHECK_INT_ARRAY(res, expected, n);
}

int main(void)
{
    int a1[] = {2, 1, 3};
    int e1[] = {2, 3, 1};
    check_case(a1, 3, e1);

    int a2[] = {5, 4, 3, 8};
    int e2[] = {5, 3, 4, 8};
    check_case(a2, 4, e2);

    int a3[] = {1, 2};
    int e3[] = {1, 2};
    check_case(a3, 2, e3);

    int a4[] = {9, 8, 7, 6, 5};
    int e4[] = {9, 7, 5, 8, 6};
    check_case(a4, 5, e4);

    puts("3069. Distribute Elements Into Two Arrays I: OK");
    return 0;
}
