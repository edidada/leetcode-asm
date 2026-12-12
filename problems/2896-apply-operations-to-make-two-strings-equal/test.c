#include "test_util.h"

int minOperations(char *s1, char *s2, int x);

int main(void)
{
    char s1[] = "1100011000";
    char s2[] = "0101001010";
    CHECK_EQ_INT(minOperations(s1, s2, 2), 4);

    char s3[] = "101101";
    char s4[] = "000000";
    CHECK_EQ_INT(minOperations(s3, s4, 6), 8);

    char s5[] = "1";
    char s6[] = "0";
    CHECK_EQ_INT(minOperations(s5, s6, 5), -1);

    char s7[] = "11";
    char s8[] = "00";
    CHECK_EQ_INT(minOperations(s7, s8, 3), 2);

    char s9[] = "010";
    char s10[] = "010";
    CHECK_EQ_INT(minOperations(s9, s10, 7), 0);

    puts("2896. Apply Operations to Make Two Strings Equal: OK");
    return 0;
}
