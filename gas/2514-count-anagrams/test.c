#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countAnagrams(char *s);

int main(void)
{
    char s1[] = "too hot to hoot";
    CHECK_EQ_INT(countAnagrams(s1), 432);

    char s2[] = "ab b";
    CHECK_EQ_INT(countAnagrams(s2), 2);

    char s3[] = "aa";
    CHECK_EQ_INT(countAnagrams(s3), 1);

    char s4[] = "abc";
    CHECK_EQ_INT(countAnagrams(s4), 6);

    char s5[] = "aabb";
    CHECK_EQ_INT(countAnagrams(s5), 6);

    char s6[] = "a b c";
    CHECK_EQ_INT(countAnagrams(s6), 1);

    char s7[] = "aaa";
    CHECK_EQ_INT(countAnagrams(s7), 1);

    char s8[] = "abc abc";
    CHECK_EQ_INT(countAnagrams(s8), 36);

    puts("2514. Count Anagrams: OK");
    return 0;
}
