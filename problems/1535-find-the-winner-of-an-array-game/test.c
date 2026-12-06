#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int getWinner(int *arr, int arrSize, int k);

int main(void)
{
    int a1[] = {2, 1, 3, 5, 4, 6, 7};
    CHECK_EQ_INT(getWinner(a1, 7, 2), 5);

    int a2[] = {3, 2, 1};
    CHECK_EQ_INT(getWinner(a2, 3, 10), 3);

    int a3[] = {1, 9, 8, 2, 3, 7, 6, 4, 5};
    CHECK_EQ_INT(getWinner(a3, 9, 7), 9);

    int a4[] = {1, 11, 22, 33, 44, 55, 66, 77, 88, 99, 100, 111, 123, 124};
    CHECK_EQ_INT(getWinner(a4, 14, 1000000000), 124);

    int a5[] = {1, 2};
    CHECK_EQ_INT(getWinner(a5, 2, 1), 2);

    puts("1535. Find the Winner of an Array Game: OK");
    return 0;
}
