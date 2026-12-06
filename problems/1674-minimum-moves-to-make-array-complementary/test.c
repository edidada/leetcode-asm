#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minMoves(int *nums, int numsSize, int limit);

int main(void)
{
    int a1[] = {1, 2, 4, 3};
    CHECK_EQ_INT(minMoves(a1, 4, 4), 1);

    int a2[] = {1, 2, 2, 1};
    CHECK_EQ_INT(minMoves(a2, 4, 2), 2);

    int a3[] = {1, 2, 1, 2};
    CHECK_EQ_INT(minMoves(a3, 4, 2), 0);

    int a4[] = {1, 2, 2, 4, 5, 5};
    CHECK_EQ_INT(minMoves(a4, 6, 5), 1);

    int a5[] = {1, 1, 1, 1, 1, 1};
    CHECK_EQ_INT(minMoves(a5, 6, 100000), 0);

    puts("1674. Minimum Moves to Make Array Complementary: OK");
    return 0;
}
