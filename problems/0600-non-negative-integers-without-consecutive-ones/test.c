#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(findIntegers(1), 2);
    CHECK_EQ_INT(findIntegers(2), 3);
    CHECK_EQ_INT(findIntegers(5), 5);
    CHECK_EQ_INT(findIntegers(7), 5);
    CHECK_EQ_INT(findIntegers(1000000000), 2178309);
    CHECK_EQ_INT(findIntegers(3), 3);

    puts("600. Non-negative Integers without Consecutive Ones: OK");
    return 0;
}
