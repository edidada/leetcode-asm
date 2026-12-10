#include "test_util.h"

int numTilings(int n);

int main(void)
{
    CHECK_EQ_INT(numTilings(1), 1);
    CHECK_EQ_INT(numTilings(2), 2);
    CHECK_EQ_INT(numTilings(3), 5);
    CHECK_EQ_INT(numTilings(4), 11);
    CHECK_EQ_INT(numTilings(5), 24);
    CHECK_EQ_INT(numTilings(30), 312342182);
    puts("790. Domino and Tromino Tiling: OK");
    return 0;
}