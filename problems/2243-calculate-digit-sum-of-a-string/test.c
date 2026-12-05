#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *digitSum(char *s, int k);

int main(void)
{
    char s1[] = "11111222223";
    CHECK_STR_EQ(digitSum(s1, 3), "135");

    char s2[] = "00000000";
    CHECK_STR_EQ(digitSum(s2, 3), "000");

    char s3[] = "1234";
    CHECK_STR_EQ(digitSum(s3, 2), "37");

    char s4[] = "123456";
    CHECK_STR_EQ(digitSum(s4, 2), "12");

    char s5[] = "12";
    CHECK_STR_EQ(digitSum(s5, 2), "12");

    char s6[] = "9999";
    CHECK_STR_EQ(digitSum(s6, 2), "99");

    char s7[] = "999999";
    CHECK_STR_EQ(digitSum(s7, 2), "99");

    puts("2243. Calculate Digit Sum of a String: OK");
    return 0;
}
