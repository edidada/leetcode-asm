#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int largestCombination(int *candidates, int candidatesSize);

int main(void)
{
    int a1[] = {16, 17, 71, 62, 12, 24, 14};
    CHECK_EQ_INT(largestCombination(a1, 7), 4);

    int a2[] = {8, 8};
    CHECK_EQ_INT(largestCombination(a2, 2), 2);

    int a3[] = {1};
    CHECK_EQ_INT(largestCombination(a3, 1), 1);

    int a4[] = {4, 4, 4};
    CHECK_EQ_INT(largestCombination(a4, 3), 3);

    int a5[] = {1, 2, 4};
    CHECK_EQ_INT(largestCombination(a5, 3), 1);

    puts("2275. Largest Combination With Bitwise AND Greater Than Zero: OK");
    return 0;
}
