#include "test_util.h"

int minMoves(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(minMoves(a1, 3), 3);

    int a2[] = {1, 1, 1};
    CHECK_EQ_INT(minMoves(a2, 3), 0);

    int a3[] = {-1, 1};
    CHECK_EQ_INT(minMoves(a3, 2), 2);

    int a4[] = {5, 6, 7, 8, 9};
    CHECK_EQ_INT(minMoves(a4, 5), 10);

    puts("453. Minimum Moves to Equal Array Elements: OK");
    return 0;
}
