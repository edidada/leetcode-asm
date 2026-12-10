#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *relativeSortArray(int *arr1, int arr1Size, int *arr2, int arr2Size,
                       int *returnSize);

static void check_case(int *arr1, int n1, int *arr2, int n2, int *expected,
                       int expected_size)
{
    int return_size = -1;
    int *result = relativeSortArray(arr1, n1, arr2, n2, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {2, 3, 1, 3, 2, 4, 6, 7, 9, 2, 19};
    int o1[] = {2, 1, 4, 3, 9, 6};
    int e1[] = {2, 2, 2, 1, 4, 3, 3, 9, 6, 7, 19};
    check_case(a1, 11, o1, 6, e1, 11);

    int a2[] = {28, 6, 22, 8, 44, 17};
    int o2[] = {22, 28, 8, 6};
    int e2[] = {22, 28, 8, 6, 17, 44};
    check_case(a2, 6, o2, 4, e2, 6);

    int a3[] = {5};
    int o3[] = {5};
    int e3[] = {5};
    check_case(a3, 1, o3, 1, e3, 1);

    int a4[] = {1, 2, 3};
    int e4[] = {1, 2, 3};
    check_case(a4, 3, NULL, 0, e4, 3);

    int a5[] = {0, 0, 1000, 2, 2, 1};
    int o5[] = {1};
    int e5[] = {1, 0, 0, 2, 2, 1000};
    check_case(a5, 6, o5, 1, e5, 6);

    int a6[] = {7, 7, 7};
    int o6[] = {7};
    int e6[] = {7, 7, 7};
    check_case(a6, 3, o6, 1, e6, 3);

    puts("1122. Relative Sort Array: OK");
    return 0;
}
