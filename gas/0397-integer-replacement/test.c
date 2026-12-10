#include "leetcode.h"
#include "test_util.h"

int integerReplacement(int n);

int main(void)
{
    CHECK_EQ_INT(integerReplacement(8), 3);
    CHECK_EQ_INT(integerReplacement(7), 4);
    CHECK_EQ_INT(integerReplacement(4), 2);
    CHECK_EQ_INT(integerReplacement(1), 0);
    CHECK_EQ_INT(integerReplacement(2147483647), 32);

    puts("397. Integer Replacement: OK");
    return 0;
}
