#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(addDigits(38), 2);
    CHECK_EQ_INT(addDigits(0), 0);
    CHECK_EQ_INT(addDigits(9), 9);
    CHECK_EQ_INT(addDigits(10), 1);
    CHECK_EQ_INT(addDigits(2147483647), 1);

    puts("258. Add Digits: OK");
    return 0;
}
