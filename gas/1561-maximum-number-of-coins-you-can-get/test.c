#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxCoins(int *piles, int pilesSize);

int main(void)
{
    int a1[] = {2, 4, 1, 2, 7, 8};
    CHECK_EQ_INT(maxCoins(a1, 6), 9);

    int a2[] = {2, 4, 5};
    CHECK_EQ_INT(maxCoins(a2, 3), 4);

    int a3[] = {9, 8, 7, 6, 5, 1, 2, 3, 4};
    CHECK_EQ_INT(maxCoins(a3, 9), 18);

    int a4[] = {1, 1, 1};
    CHECK_EQ_INT(maxCoins(a4, 3), 1);

    int a5[] = {1, 2, 3, 4, 5, 6};
    CHECK_EQ_INT(maxCoins(a5, 6), 8);

    int a6[] = {10000, 10000, 10000};
    CHECK_EQ_INT(maxCoins(a6, 3), 10000);

    puts("1561. Maximum Number of Coins You Can Get: OK");
    return 0;
}
