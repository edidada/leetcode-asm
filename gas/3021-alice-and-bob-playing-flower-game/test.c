#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long flowerGame(int n, int m);

int main(void)
{
    CHECK_EQ_INT(flowerGame(3, 2), 3);
    CHECK_EQ_INT(flowerGame(1, 1), 0);
    CHECK_EQ_INT(flowerGame(2, 3), 3);
    CHECK_EQ_INT(flowerGame(3, 3), 4);
    CHECK_EQ_INT(flowerGame(5, 5), 12);

    puts("3021. Alice and Bob Playing Flower Game: OK");
    return 0;
}
