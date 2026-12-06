#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *arraysIntersection(int *arr1, int arr1Size,
                        int *arr2, int arr2Size,
                        int *arr3, int arr3Size,
                        int *returnSize);

static void check_case(int *a1, int n1, int *a2, int n2,
                       int *a3, int n3, int *expected, int expected_size)
{
    int return_size = -1;
    int *result = arraysIntersection(a1, n1, a2, n2, a3, n3, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    int b1[] = {1, 2, 5, 7, 9};
    int c1[] = {1, 3, 4, 5, 8};
    int e1[] = {1, 5};
    check_case(a1, 5, b1, 5, c1, 5, e1, 2);

    int a2[] = {197, 418, 523, 876, 1356};
    int b2[] = {501, 880, 1593, 1710, 1870};
    int c2[] = {521, 682, 1337, 1394, 1760};
    int e2[] = {0};
    check_case(a2, 5, b2, 5, c2, 5, e2, 0);

    int a3[] = {1, 2, 3};
    int b3[] = {1, 2, 3};
    int c3[] = {1, 2, 3};
    int e3[] = {1, 2, 3};
    check_case(a3, 3, b3, 3, c3, 3, e3, 3);

    int a4[] = {1, 5, 10};
    int b4[] = {2, 5, 8};
    int c4[] = {5, 10, 20};
    int e4[] = {5};
    check_case(a4, 3, b4, 3, c4, 3, e4, 1);

    int a5[] = {1, 3, 5, 7};
    int b5[] = {1, 2, 3, 4, 5, 6};
    int c5[] = {1, 3, 5, 9};
    int e5[] = {1, 3, 5};
    check_case(a5, 4, b5, 6, c5, 4, e5, 3);

    puts("1213. Intersection of Three Sorted Arrays: OK");
    return 0;
}
