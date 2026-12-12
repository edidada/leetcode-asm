#include <stdbool.h>
#include "test_util.h"

bool consecutiveSetBits(int n);

int main(void)
{
    CHECK_EQ_INT(consecutiveSetBits(6), 1);
    CHECK_EQ_INT(consecutiveSetBits(5), 0);
    CHECK_EQ_INT(consecutiveSetBits(7), 0);
    CHECK_EQ_INT(consecutiveSetBits(3), 1);
    CHECK_EQ_INT(consecutiveSetBits(12), 1);
    CHECK_EQ_INT(consecutiveSetBits(15), 0);

    puts("3950. Exactly One Consecutive Set Bits Pair: OK");
    return 0;
}