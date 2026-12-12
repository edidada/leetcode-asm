#include "test_util.h"

int minMoves(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 1, 3};
    CHECK_EQ_INT(minMoves(a1, 3), 3);

    int a2[] = {4, 4, 5};
    CHECK_EQ_INT(minMoves(a2, 3), 2);

    int a3[] = {1};
    CHECK_EQ_INT(minMoves(a3, 1), 0);

    puts("3736. Minimum Moves to Equal Array Elements III: OK");
    return 0;
}
