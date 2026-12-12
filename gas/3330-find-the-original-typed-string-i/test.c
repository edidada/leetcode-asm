#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int possibleStringCount(char *word);

int main(void)
{
    CHECK_EQ_INT(possibleStringCount("abbcccc"), 5);
    CHECK_EQ_INT(possibleStringCount("abcd"), 1);
    CHECK_EQ_INT(possibleStringCount("aaaa"), 4);
    CHECK_EQ_INT(possibleStringCount("a"), 1);
    CHECK_EQ_INT(possibleStringCount("aabbbcc"), 5);

    puts("3330. Find the Original Typed String I: OK");
    return 0;
}
