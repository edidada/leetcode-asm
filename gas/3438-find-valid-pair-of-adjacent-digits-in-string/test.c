#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *findValidPair(char *s);

int main(void)
{
    CHECK_STR_EQ(findValidPair("2523533"), "23");
    CHECK_STR_EQ(findValidPair("22333"), "23");
    CHECK_STR_EQ(findValidPair("22"), "");
    CHECK_STR_EQ(findValidPair("1234"), "");
    CHECK_STR_EQ(findValidPair("11"), "");

    puts("3438. Find Valid Pair of Adjacent Digits in String: OK");
    return 0;
}
