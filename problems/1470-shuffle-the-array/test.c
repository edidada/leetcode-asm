#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *shuffle(int *nums, int numsSize, int n, int *returnSize);

static void check_case(int *nums, int size, int n, int *expected)
{
    int return_size = -1;
    int *result = shuffle(nums, size, n, &return_size);
    CHECK_EQ_INT(return_size, size);
    CHECK_INT_ARRAY(result, expected, size);
}

int main(void)
{
    int a1[] = {2, 5, 1, 3, 4, 7};
    int e1[] = {2, 3, 5, 4, 1, 7};
    check_case(a1, 6, 3, e1);

    int a2[] = {1, 2, 3, 4, 4, 3, 2, 1};
    int e2[] = {1, 4, 2, 3, 3, 2, 4, 1};
    check_case(a2, 8, 4, e2);

    int a3[] = {1, 1, 2, 2};
    int e3[] = {1, 2, 1, 2};
    check_case(a3, 4, 2, e3);

    int a4[] = {1, 2};
    int e4[] = {1, 2};
    check_case(a4, 2, 1, e4);

    puts("1470. Shuffle the Array: OK");
    return 0;
}
