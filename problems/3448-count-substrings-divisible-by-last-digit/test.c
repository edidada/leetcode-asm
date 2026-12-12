#include "test_util.h"

long long countSubstrings(char *s);

int main(void)
{
    char a1[] = "12936";
    CHECK_EQ_INT(countSubstrings(a1), 11);

    char a2[] = "5701283";
    CHECK_EQ_INT(countSubstrings(a2), 18);

    char a3[] = "1010101010";
    CHECK_EQ_INT(countSubstrings(a3), 25);

    char a4[] = "1";
    CHECK_EQ_INT(countSubstrings(a4), 1);

    char a5[] = "20";
    CHECK_EQ_INT(countSubstrings(a5), 1);

    puts("3448. Count Substrings Divisible By Last Digit: OK");
    return 0;
}
