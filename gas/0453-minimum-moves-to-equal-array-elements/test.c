#include "test_util.h"

int minMoves(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {1, 2, 3};
        CHECK_EQ_INT(minMoves(a, 3), 3);
    }
    {
        int a[] = {1, 1, 1};
        CHECK_EQ_INT(minMoves(a, 3), 0);
    }
    {
        int a[] = {-1000000000, 1000000000};
        CHECK_EQ_INT(minMoves(a, 2), 2000000000);
    }

    puts("453. Minimum Moves to Equal Array Elements: OK");
    return 0;
}