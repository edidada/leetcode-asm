#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *maximumOddBinaryNumber(char *s);

int main(void)
{
    char s1[] = "010";
    CHECK_STR_EQ(maximumOddBinaryNumber(s1), "001");

    char s2[] = "0101";
    CHECK_STR_EQ(maximumOddBinaryNumber(s2), "1001");

    char s3[] = "1";
    CHECK_STR_EQ(maximumOddBinaryNumber(s3), "1");

    char s4[] = "0111";
    CHECK_STR_EQ(maximumOddBinaryNumber(s4), "1101");

    char s5[] = "0001";
    CHECK_STR_EQ(maximumOddBinaryNumber(s5), "0001");

    char s6[] = "1111";
    CHECK_STR_EQ(maximumOddBinaryNumber(s6), "1111");

    puts("2864. Maximum Odd Binary Number: OK");
    return 0;
}
