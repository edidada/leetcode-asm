#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *recoverArray(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, int *expected, int m)
{
    int return_size = -1;
    int *result = recoverArray(nums, n, &return_size);
    CHECK_EQ_INT(return_size, m);
    CHECK_INT_ARRAY(result, expected, m);
}

int main(void)
{
    int a1[] = {2, 10, 6, 4, 8, 12};
    int e1[] = {3, 7, 11};
    check_case(a1, 6, e1, 3);

    int a2[] = {1, 1, 3, 3};
    int e2[] = {2, 2};
    check_case(a2, 4, e2, 2);

    int a3[] = {5, 435};
    int e3[] = {220};
    check_case(a3, 2, e3, 1);

    int a4[] = {1, 3, 5, 7};
    int e4[] = {2, 6};
    check_case(a4, 4, e4, 2);

    puts("2122. Recover the Original Array: OK");
    return 0;
}
