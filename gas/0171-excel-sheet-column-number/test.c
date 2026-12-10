#include "test_util.h"

int titleToNumber(char *columnTitle);

int main(void)
{
    CHECK_EQ_INT(titleToNumber("A"), 1);
    CHECK_EQ_INT(titleToNumber("AB"), 28);
    CHECK_EQ_INT(titleToNumber("ZY"), 701);
    CHECK_EQ_INT(titleToNumber("ZZZ"), 18278);
    CHECK_EQ_INT(titleToNumber("FXSHRXW"), 2147483647);

    puts("171. Excel Sheet Column Number: OK");
    return 0;
}
