#include "test_util.h"

int minMoves2(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {1, 2, 3};
        CHECK_EQ_INT(minMoves2(a, 3), 2);
    }
    {
        int a[] = {1, 10, 2, 9};
        CHECK_EQ_INT(minMoves2(a, 4), 16);
    }
    {
        int a[] = {1, 0, 0, 8, 6};
        CHECK_EQ_INT(minMoves2(a, 5), 14);
    }
    {
        int a[] = {5};
        CHECK_EQ_INT(minMoves2(a, 1), 0);
    }

    puts("462. Minimum Moves to Equal Array Elements II: OK");
    return 0;
}