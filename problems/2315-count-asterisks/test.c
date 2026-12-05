#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countAsterisks(char *s);

int main(void)
{
    CHECK_EQ_INT(countAsterisks("l|*e*et|c**o|*de|"), 2);
    CHECK_EQ_INT(countAsterisks("iamprogrammer"), 0);
    CHECK_EQ_INT(countAsterisks("yo|uar|e**|k|l***|o|*e"), 5);
    CHECK_EQ_INT(countAsterisks("|*|"), 0);
    CHECK_EQ_INT(countAsterisks("**|***|**"), 4);
    CHECK_EQ_INT(countAsterisks("*|*|*"), 2);
    CHECK_EQ_INT(countAsterisks("|**|*"), 1);

    puts("2315. Count Asterisks: OK");
    return 0;
}
