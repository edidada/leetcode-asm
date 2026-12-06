#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *sortByBits(int *arr, int arrSize, int *returnSize);

static void check_case(int *arr, int n, int *expected, int expected_size)
{
    int return_size = -1;
    int *result = sortByBits(arr, n, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {0, 1, 2, 3, 4, 5, 6, 7, 8};
    int e1[] = {0, 1, 2, 4, 8, 3, 5, 6, 7};
    check_case(a1, 9, e1, 9);

    int a2[] = {1024, 512, 256, 128, 64, 32, 16, 8, 4, 2, 1};
    int e2[] = {1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024};
    check_case(a2, 11, e2, 11);

    int a3[] = {2, 3, 5, 7, 11, 13, 17, 19};
    int e3[] = {2, 3, 5, 17, 7, 11, 13, 19};
    check_case(a3, 8, e3, 8);

    int a4[] = {10000, 10000};
    int e4[] = {10000, 10000};
    check_case(a4, 2, e4, 2);

    int a5[] = {0};
    int e5[] = {0};
    check_case(a5, 1, e5, 1);

    puts("1356. Sort Integers by The Number of 1 Bits: OK");
    return 0;
}
