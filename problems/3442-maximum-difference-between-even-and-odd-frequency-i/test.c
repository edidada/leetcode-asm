#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxDifference(char *s);

int main(void)
{
    CHECK_EQ_INT(maxDifference("aaaaabbc"), 3);
    CHECK_EQ_INT(maxDifference("abcabcab"), 1);
    CHECK_EQ_INT(maxDifference("aab"), -1);

    puts("3442. Maximum Difference Between Even and Odd Frequency I: OK");
    return 0;
}
