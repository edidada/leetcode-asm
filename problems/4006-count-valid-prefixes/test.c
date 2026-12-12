#include <stdbool.h>
#include "test_util.h"

int countValidPrefixes(char *s);

int main(void)
{
    CHECK_EQ_INT(countValidPrefixes("01"), 2);
    CHECK_EQ_INT(countValidPrefixes("000"), 1);
    CHECK_EQ_INT(countValidPrefixes("00011"), 2);
    CHECK_EQ_INT(countValidPrefixes("1"), 1);
    CHECK_EQ_INT(countValidPrefixes(""), 0);

    puts("4006. Count Valid Prefixes: OK");
    return 0;
}