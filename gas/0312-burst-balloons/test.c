#include "test_util.h"

int maxCoins(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {3, 1, 5, 8};
        CHECK_EQ_INT(maxCoins(a, 4), 167);
    }
    {
        int a[] = {1, 5};
        CHECK_EQ_INT(maxCoins(a, 2), 10);
    }
    {
        int a[] = {7};
        CHECK_EQ_INT(maxCoins(a, 1), 7);
    }
    {
        CHECK_EQ_INT(maxCoins(NULL, 0), 0);
    }
    puts("312. Burst Balloons: OK");
    return 0;
}