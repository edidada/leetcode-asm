#include "leetcode.h"
#include "test_util.h"

int rangeBitwiseAnd(int left, int right);

int main(void)
{
    CHECK_EQ_INT(rangeBitwiseAnd(5, 7), 4);
    CHECK_EQ_INT(rangeBitwiseAnd(0, 0), 0);
    CHECK_EQ_INT(rangeBitwiseAnd(1, 2147483647), 0);
    CHECK_EQ_INT(rangeBitwiseAnd(6, 7), 6);

    puts("201. Bitwise AND of Numbers Range: OK");
    return 0;
}
