#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findTheDistanceValue(int *arr1, int arr1Size, int *arr2, int arr2Size,
                         int d);

int main(void)
{
    int a1[] = {4, 5, 8};
    int b1[] = {10, 9, 1, 8};
    CHECK_EQ_INT(findTheDistanceValue(a1, 3, b1, 4, 2), 2);

    int a2[] = {1, 4, 2, 3};
    int b2[] = {-4, -3, 6, 10, 20, 30};
    CHECK_EQ_INT(findTheDistanceValue(a2, 4, b2, 6, 3), 2);

    int a3[] = {2, 1, 100, 3};
    int b3[] = {-5, -2, 10, -3, 7};
    CHECK_EQ_INT(findTheDistanceValue(a3, 4, b3, 5, 6), 1);

    int a4[] = {1};
    int b4[] = {2};
    CHECK_EQ_INT(findTheDistanceValue(a4, 1, b4, 1, 0), 1);

    int a5[] = {1};
    int b5[] = {3};
    CHECK_EQ_INT(findTheDistanceValue(a5, 1, b5, 1, 1), 1);

    puts("1385. Find the Distance Value Between Two Arrays: OK");
    return 0;
}
