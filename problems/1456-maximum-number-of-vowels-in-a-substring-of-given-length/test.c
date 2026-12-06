#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxVowels(char *s, int k);

int main(void)
{
    char s1[] = "abciiidef";
    CHECK_EQ_INT(maxVowels(s1, 3), 3);

    char s2[] = "aeiou";
    CHECK_EQ_INT(maxVowels(s2, 2), 2);

    char s3[] = "leetcode";
    CHECK_EQ_INT(maxVowels(s3, 3), 2);

    char s4[] = "rhythms";
    CHECK_EQ_INT(maxVowels(s4, 4), 0);

    char s5[] = "tryhard";
    CHECK_EQ_INT(maxVowels(s5, 4), 1);

    char s6[] = "a";
    CHECK_EQ_INT(maxVowels(s6, 1), 1);

    puts("1456. Maximum Number of Vowels in a Substring of Given Length: OK");
    return 0;
}
