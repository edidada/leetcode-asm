#include <stdbool.h>
#include "test_util.h"

int vowelConsonantScore(char *s);

int main(void)
{
    char a[] = "cooear";
    CHECK_EQ_INT(vowelConsonantScore(a), 2);
    char b[] = "axeyizou";
    CHECK_EQ_INT(vowelConsonantScore(b), 1);
    char c[] = "aeiou";
    CHECK_EQ_INT(vowelConsonantScore(c), 0);
    char d[] = "a1 b2";
    CHECK_EQ_INT(vowelConsonantScore(d), 1);
    char e[] = "bcdfg aeiou";
    CHECK_EQ_INT(vowelConsonantScore(e), 1);

    puts("3813. Vowel-Consonant Score: OK");
    return 0;
}