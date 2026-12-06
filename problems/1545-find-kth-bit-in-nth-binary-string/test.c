#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char findKthBit(int n, int k);

int main(void)
{
    CHECK_EQ_INT(findKthBit(3, 1), '0');
    CHECK_EQ_INT(findKthBit(4, 11), '1');
    CHECK_EQ_INT(findKthBit(1, 1), '0');
    CHECK_EQ_INT(findKthBit(2, 1), '0');
    CHECK_EQ_INT(findKthBit(2, 2), '1');
    CHECK_EQ_INT(findKthBit(2, 3), '1');
    CHECK_EQ_INT(findKthBit(3, 4), '1');
    CHECK_EQ_INT(findKthBit(3, 5), '0');
    CHECK_EQ_INT(findKthBit(3, 7), '1');
    CHECK_EQ_INT(findKthBit(4, 1), '0');

    puts("1545. Find Kth Bit in Nth Binary String: OK");
    return 0;
}
