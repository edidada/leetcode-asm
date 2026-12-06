#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minSwaps(char *s);

int main(void)
{
    CHECK_EQ_INT(minSwaps("111000"), 1);
    CHECK_EQ_INT(minSwaps("010"), 0);
    CHECK_EQ_INT(minSwaps("1110"), -1);
    CHECK_EQ_INT(minSwaps("0"), 0);
    CHECK_EQ_INT(minSwaps("100"), 1);
    CHECK_EQ_INT(minSwaps("0101"), 0);
    CHECK_EQ_INT(minSwaps("000111"), 1);

    puts("1864. Minimum Number of Swaps to Make the Binary String Alternating: OK");
    return 0;
}
