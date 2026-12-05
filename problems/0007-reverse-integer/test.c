#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(reverse(123), 321);
    CHECK_EQ_INT(reverse(-123), -321);
    CHECK_EQ_INT(reverse(120), 21);
    CHECK_EQ_INT(reverse(0), 0);
    CHECK_EQ_INT(reverse(7), 7);
    CHECK_EQ_INT(reverse(-7), -7);
    CHECK_EQ_INT(reverse(1463847412), 2147483641);
    CHECK_EQ_INT(reverse(1534236469), 0);
    CHECK_EQ_INT(reverse(2147483647), 0);
    CHECK_EQ_INT(reverse(-2147483648), 0);

    puts("7. Reverse Integer: OK");
    return 0;
}
