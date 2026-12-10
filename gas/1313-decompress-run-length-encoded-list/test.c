#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *decompressRLElist(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, int *expected, int expected_size)
{
    int return_size = -1;
    int *result = decompressRLElist(nums, n, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    int e1[] = {2, 4, 4, 4};
    check_case(a1, 4, e1, 4);

    int a2[] = {1, 1, 2, 3};
    int e2[] = {1, 3, 3};
    check_case(a2, 4, e2, 3);

    int a3[] = {2, 4};
    int e3[] = {4, 4};
    check_case(a3, 2, e3, 2);

    int a4[] = {3, 1, 2, 2};
    int e4[] = {1, 1, 1, 2, 2};
    check_case(a4, 4, e4, 5);

    int a5[] = {1, 100};
    int e5[] = {100};
    check_case(a5, 2, e5, 1);

    int a6[] = {4, 5};
    int e6[] = {5, 5, 5, 5};
    check_case(a6, 2, e6, 4);

    puts("1313. Decompress Run-Length Encoded List: OK");
    return 0;
}
