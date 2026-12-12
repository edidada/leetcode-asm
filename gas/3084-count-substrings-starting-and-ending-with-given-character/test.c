#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long countSubstrings(char *s, char c);

int main(void)
{
    char s1[] = "abada";
    CHECK_EQ_INT(countSubstrings(s1, 'a'), 6);

    char s2[] = "zzz";
    CHECK_EQ_INT(countSubstrings(s2, 'z'), 6);

    char s3[] = "abc";
    CHECK_EQ_INT(countSubstrings(s3, 'd'), 0);

    char s4[] = "aaaa";
    CHECK_EQ_INT(countSubstrings(s4, 'a'), 10);

    char s5[] = "abcabc";
    CHECK_EQ_INT(countSubstrings(s5, 'c'), 3);

    puts("3084. Count Substrings Starting and Ending with Given Character: OK");
    return 0;
}
