#include "test_util.h"

int myAtoi(char *s);

int main(void)
{
    CHECK_EQ_INT(myAtoi("42"), 42);
    CHECK_EQ_INT(myAtoi("   -42"), -42);
    CHECK_EQ_INT(myAtoi("4193 with words"), 4193);
    CHECK_EQ_INT(myAtoi("words and 987"), 0);
    CHECK_EQ_INT(myAtoi("-91283472332"), -2147483648);
    CHECK_EQ_INT(myAtoi("91283472332"), 2147483647);
    CHECK_EQ_INT(myAtoi("+1"), 1);
    CHECK_EQ_INT(myAtoi("  +0 123"), 0);
    CHECK_EQ_INT(myAtoi("2147483648"), 2147483647);
    CHECK_EQ_INT(myAtoi("-2147483648"), -2147483648);
    CHECK_EQ_INT(myAtoi("-2147483649"), -2147483648);
    CHECK_EQ_INT(myAtoi("3.14159"), 3);
    CHECK_EQ_INT(myAtoi("00000-42a1234"), 0);
    CHECK_EQ_INT(myAtoi("  -0012a42"), -12);
    CHECK_EQ_INT(myAtoi(""), 0);
    CHECK_EQ_INT(myAtoi("   "), 0);
    CHECK_EQ_INT(myAtoi("-"), 0);
    CHECK_EQ_INT(myAtoi("+"), 0);
    CHECK_EQ_INT(myAtoi("+-+-12"), 0);

    static char big[64];
    memset(big, '7', 40);
    big[40] = '\0';
    CHECK_EQ_INT(myAtoi(big), 2147483647);

    puts("8. String to Integer (atoi): OK");
    return 0;
}
