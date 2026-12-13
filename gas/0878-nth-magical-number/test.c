#include "leetcode.h"
#include "test_util.h"

int nthMagicalNumber(int n, int a, int b);

int main(void)
{
    CHECK_EQ_INT(nthMagicalNumber(1, 2, 3), 2);
    CHECK_EQ_INT(nthMagicalNumber(4, 2, 3), 6);
    CHECK_EQ_INT(nthMagicalNumber(5, 2, 4), 10);
    CHECK_EQ_INT(nthMagicalNumber(3, 6, 4), 8);
    CHECK_EQ_INT(nthMagicalNumber(1000000000, 40000, 40000), 999720007);
    puts("878. Nth Magical Number: OK");
    return 0;
}