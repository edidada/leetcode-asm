#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(mySqrt(0), 0);
    CHECK_EQ_INT(mySqrt(1), 1);
    CHECK_EQ_INT(mySqrt(4), 2);
    CHECK_EQ_INT(mySqrt(8), 2);
    CHECK_EQ_INT(mySqrt(9), 3);
    CHECK_EQ_INT(mySqrt(15), 3);
    CHECK_EQ_INT(mySqrt(16), 4);
    CHECK_EQ_INT(mySqrt(2147395599), 46339);
    CHECK_EQ_INT(mySqrt(2147483647), 46340);

    puts("69. Sqrt(x): OK");
    return 0;
}
