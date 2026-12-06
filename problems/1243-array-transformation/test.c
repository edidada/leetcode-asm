#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *transformArray(int *arr, int arrSize, int *returnSize);

static void check_case(int *arr, int n, int *expected, int expected_size)
{
    int return_size = -1;
    int *result = transformArray(arr, n, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {6, 2, 3, 4};
    int e1[] = {6, 3, 3, 4};
    check_case(a1, 4, e1, 4);

    int a2[] = {1, 6, 3, 4, 3, 5};
    int e2[] = {1, 4, 4, 4, 4, 5};
    check_case(a2, 6, e2, 6);

    int a3[] = {1, 2, 3};
    int e3[] = {1, 2, 3};
    check_case(a3, 3, e3, 3);

    int a4[] = {3, 2, 1};
    int e4[] = {3, 2, 1};
    check_case(a4, 3, e4, 3);

    int a5[] = {1, 1, 1};
    int e5[] = {1, 1, 1};
    check_case(a5, 3, e5, 3);

    puts("1243. Array Transformation: OK");
    return 0;
}
