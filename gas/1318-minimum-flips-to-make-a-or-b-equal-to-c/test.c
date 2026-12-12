#include "test_util.h"

int minFlips(int a, int b, int c);

int main(void)
{
    CHECK_EQ_INT(minFlips(2, 6, 5), 3);
    CHECK_EQ_INT(minFlips(4, 2, 7), 1);
    CHECK_EQ_INT(minFlips(1, 2, 3), 0);
    CHECK_EQ_INT(minFlips(8, 3, 5), 3);
    puts("1318. Minimum Flips to Make a OR b Equal to c: OK");
    return 0;
}