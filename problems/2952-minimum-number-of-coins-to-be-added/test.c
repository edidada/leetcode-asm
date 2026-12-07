#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumAddedCoins(int *coins, int coinsSize, int target);

int main(void)
{
    int a1[] = {1, 4, 10};
    CHECK_EQ_INT(minimumAddedCoins(a1, 3, 19), 2);

    int a2[] = {1, 4, 10, 5, 7, 19};
    CHECK_EQ_INT(minimumAddedCoins(a2, 6, 19), 1);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(minimumAddedCoins(a3, 3, 20), 3);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(minimumAddedCoins(a4, 3, 6), 0);

    int a5[] = {1};
    CHECK_EQ_INT(minimumAddedCoins(a5, 1, 1), 0);

    puts("2952. Minimum Number of Coins to be Added: OK");
    return 0;
}
