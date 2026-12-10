#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minBitFlips(int start, int goal);

int main(void)
{
    CHECK_EQ_INT(minBitFlips(10, 7), 3);
    CHECK_EQ_INT(minBitFlips(3, 4), 3);
    CHECK_EQ_INT(minBitFlips(0, 0), 0);
    CHECK_EQ_INT(minBitFlips(1, 2), 2);
    CHECK_EQ_INT(minBitFlips(0, 1), 1);
    CHECK_EQ_INT(minBitFlips(1023, 0), 10);
    CHECK_EQ_INT(minBitFlips(123, 123), 0);

    puts("2220. Minimum Bit Flips to Convert Number: OK");
    return 0;
}
