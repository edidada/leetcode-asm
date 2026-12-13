#include "leetcode.h"
#include "test_util.h"

int findComplement(int num);

int main(void)
{
    CHECK_EQ_INT(findComplement(5), 2);
    CHECK_EQ_INT(findComplement(1), 0);
    CHECK_EQ_INT(findComplement(2147483647), 0);
    CHECK_EQ_INT(findComplement(1073741824), 1073741823);
    CHECK_EQ_INT(findComplement(10), 5);

    puts("476. Number Complement: OK");
    return 0;
}
