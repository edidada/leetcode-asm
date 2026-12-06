#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countElements(int *arr, int arrSize);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(countElements(a1, 3), 2);

    int a2[] = {1, 1, 3, 3, 5, 5, 7, 7};
    CHECK_EQ_INT(countElements(a2, 8), 0);

    int a3[] = {1, 3, 2, 3, 5, 6};
    CHECK_EQ_INT(countElements(a3, 6), 3);

    int a4[] = {1, 1, 2, 2};
    CHECK_EQ_INT(countElements(a4, 4), 2);

    int a5[] = {0};
    CHECK_EQ_INT(countElements(a5, 1), 0);

    int a6[] = {0, 1};
    CHECK_EQ_INT(countElements(a6, 2), 1);

    int a7[] = {1, 2, 2, 3};
    CHECK_EQ_INT(countElements(a7, 4), 3);

    int a8[] = {5, 5, 5};
    CHECK_EQ_INT(countElements(a8, 3), 0);

    int a9[] = {1, 2, 3, 4};
    CHECK_EQ_INT(countElements(a9, 4), 3);

    puts("1426. Counting Elements: OK");
    return 0;
}
