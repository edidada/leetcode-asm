#include "test_util.h"

int change(int amount, int *coins, int coinsSize);

int main(void)
{
    {
        int c[] = {1, 2, 5};
        CHECK_EQ_INT(change(5, c, 3), 4);
    }
    {
        int c[] = {2};
        CHECK_EQ_INT(change(3, c, 1), 0);
    }
    {
        int c[] = {10};
        CHECK_EQ_INT(change(10, c, 1), 1);
    }
    {
        int c[] = {1, 2, 5};
        CHECK_EQ_INT(change(0, c, 3), 1);
    }

    puts("518. Coin Change II: OK");
    return 0;
}