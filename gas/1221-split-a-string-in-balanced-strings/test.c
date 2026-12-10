#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int balancedStringSplit(char *s);

int main(void)
{
    CHECK_EQ_INT(balancedStringSplit("RLRRLLRLRL"), 4);
    CHECK_EQ_INT(balancedStringSplit("RLRRRLLRLL"), 2);
    CHECK_EQ_INT(balancedStringSplit("LLLLRRRR"), 1);
    CHECK_EQ_INT(balancedStringSplit("RL"), 1);
    CHECK_EQ_INT(balancedStringSplit("RLLR"), 2);
    CHECK_EQ_INT(balancedStringSplit("LR"), 1);
    CHECK_EQ_INT(balancedStringSplit("RLRLRLRL"), 4);

    puts("1221. Split a String in Balanced Strings: OK");
    return 0;
}
