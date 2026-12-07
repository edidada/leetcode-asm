#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int longestContinuousSubstring(char *s);

int main(void)
{
    CHECK_EQ_INT(longestContinuousSubstring((char *)"abacaba"), 2);
    CHECK_EQ_INT(longestContinuousSubstring((char *)"abcde"), 5);
    CHECK_EQ_INT(longestContinuousSubstring((char *)"zab"), 2);
    CHECK_EQ_INT(longestContinuousSubstring((char *)"a"), 1);
    CHECK_EQ_INT(longestContinuousSubstring((char *)"abcdefghijklmnopqrstuvwxyz"), 26);

    puts("2414. Length of the Longest Alphabetical Continuous Substring: OK");
    return 0;
}
