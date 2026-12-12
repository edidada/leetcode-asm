#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int possibleStringCount(char *word, int k);

int main(void)
{
    CHECK_EQ_INT(possibleStringCount("aabbccdd", 7), 5);
    CHECK_EQ_INT(possibleStringCount("aabbccdd", 8), 1);
    CHECK_EQ_INT(possibleStringCount("aaabbb", 3), 8);
    CHECK_EQ_INT(possibleStringCount("a", 1), 1);
    CHECK_EQ_INT(possibleStringCount("a", 2), 0);
    CHECK_EQ_INT(possibleStringCount("aaa", 2), 2);
    CHECK_EQ_INT(possibleStringCount("aaa", 4), 0);
    CHECK_EQ_INT(possibleStringCount("aabb", 3), 3);
    CHECK_EQ_INT(possibleStringCount("abc", 2), 1);

    puts("3333. Find the Original Typed String II: OK");
    return 0;
}
