#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(findComplement(5), 2);
    CHECK_EQ_INT(findComplement(1), 0);
    CHECK_EQ_INT(findComplement(2), 1);
    CHECK_EQ_INT(findComplement(7), 0);
    CHECK_EQ_INT(findComplement(10), 5);
    CHECK_EQ_INT(findComplement(2147483647), 0);

    puts("476. Number Complement: OK");
    return 0;
}
