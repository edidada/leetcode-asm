#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minFlips(char *s);

int main(void)
{
    CHECK_EQ_INT(minFlips("111000"), 2);
    CHECK_EQ_INT(minFlips("010"), 0);
    CHECK_EQ_INT(minFlips("0"), 0);
    CHECK_EQ_INT(minFlips("000"), 1);
    CHECK_EQ_INT(minFlips("1110"), 1);

    puts("1888. Minimum Number of Flips to Make the Binary String Alternating: OK");
    return 0;
}
