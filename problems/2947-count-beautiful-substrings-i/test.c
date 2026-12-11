#include "test_util.h"

int beautifulSubstrings(char *s, int k);

int main(void)
{
    char s1[] = "baeyh";
    CHECK_EQ_INT(beautifulSubstrings(s1, 2), 2);

    char s2[] = "abba";
    CHECK_EQ_INT(beautifulSubstrings(s2, 1), 3);

    char s3[] = "aeiou";
    CHECK_EQ_INT(beautifulSubstrings(s3, 1), 0);

    char s4[] = "a";
    CHECK_EQ_INT(beautifulSubstrings(s4, 1), 0);

    char s5[] = "bcbc";
    CHECK_EQ_INT(beautifulSubstrings(s5, 1), 0);

    puts("2947. Count Beautiful Substrings I: OK");
    return 0;
}
