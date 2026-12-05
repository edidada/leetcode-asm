#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findLucky(int *arr, int arrSize);

int main(void)
{
    int a1[] = {2, 2, 3, 4};
    CHECK_EQ_INT(findLucky(a1, 4), 2);

    int a2[] = {1, 2, 2, 3, 3, 3};
    CHECK_EQ_INT(findLucky(a2, 6), 3);

    int a3[] = {2, 2, 2, 3, 3};
    CHECK_EQ_INT(findLucky(a3, 5), -1);

    int a4[] = {1};
    CHECK_EQ_INT(findLucky(a4, 1), 1);

    int a5[] = {5};
    CHECK_EQ_INT(findLucky(a5, 1), -1);

    int a6[] = {7, 7, 7, 7, 7, 7, 7};
    CHECK_EQ_INT(findLucky(a6, 7), 7);

    int a7[] = {4, 4, 4, 4, 5, 5, 5, 5, 5};
    CHECK_EQ_INT(findLucky(a7, 9), 4);

    puts("1394. Find Lucky Integer in an Array: OK");
    return 0;
}
