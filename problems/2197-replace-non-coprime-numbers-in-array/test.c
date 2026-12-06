#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *replaceNonCoprimes(int *nums, int numsSize, int *returnSize);

static void check(int *nums, int n, int *expected, int expected_size)
{
    int return_size = -1;
    int *result = replaceNonCoprimes(nums, n, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {6, 10, 15};
    int e1[] = {45};
    check(a1, 3, e1, 1);

    int a2[] = {2, 3, 5};
    int e2[] = {2, 3, 5};
    check(a2, 3, e2, 3);

    int a3[] = {2, 2, 2};
    int e3[] = {2};
    check(a3, 3, e3, 1);

    int a4[] = {4, 6, 3};
    int e4[] = {12};
    check(a4, 3, e4, 1);

    int a5[] = {1, 1, 1};
    int e5[] = {1, 1, 1};
    check(a5, 3, e5, 3);

    puts("2197. Replace Non-Coprime Numbers in Array: OK");
    return 0;
}
