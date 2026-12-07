#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long totalCost(int *costs, int costsSize, int k, int candidates);

int main(void)
{
    int c1[] = {17, 12, 10, 2, 7, 2, 11, 20, 8, 8, 10, 5, 7};
    CHECK_EQ_INT(totalCost(c1, 13, 3, 4), 11);

    int c2[] = {1, 2, 4, 1};
    CHECK_EQ_INT(totalCost(c2, 4, 3, 3), 4);

    int c3[] = {5};
    CHECK_EQ_INT(totalCost(c3, 1, 1, 1), 5);

    int c4[] = {10, 1, 2, 3};
    CHECK_EQ_INT(totalCost(c4, 4, 2, 4), 3);

    int c5[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(totalCost(c5, 5, 5, 2), 5);

    int c6[] = {3, 2, 7, 7, 1, 2};
    CHECK_EQ_INT(totalCost(c6, 6, 6, 1), 22);

    int c7[] = {31, 25, 72, 79, 74, 65, 84, 91, 30, 73};
    CHECK_EQ_INT(totalCost(c7, 10, 5, 2), 231);

    puts("2462. Total Cost to Hire K Workers: OK");
    return 0;
}
