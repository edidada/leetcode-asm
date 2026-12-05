#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *rearrangeArray(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int size, int *expected)
{
    int return_size = -1;
    int *result = rearrangeArray(nums, size, &return_size);
    CHECK_EQ_INT(return_size, size);
    CHECK_INT_ARRAY(result, expected, size);
}

int main(void)
{
    int a1[] = {3, 1, -2, -5, 2, -4};
    int e1[] = {3, -2, 1, -5, 2, -4};
    check_case(a1, 6, e1);

    int a2[] = {-1, 1};
    int e2[] = {1, -1};
    check_case(a2, 2, e2);

    int a3[] = {1, 2, -1, -2};
    int e3[] = {1, -1, 2, -2};
    check_case(a3, 4, e3);

    int a4[] = {-5, -4, 5, 4};
    int e4[] = {5, -5, 4, -4};
    check_case(a4, 4, e4);

    int a5[] = {2, -3};
    int e5[] = {2, -3};
    check_case(a5, 2, e5);

    puts("2149. Rearrange Array Elements by Sign: OK");
    return 0;
}
