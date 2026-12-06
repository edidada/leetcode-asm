#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countVowelSubstrings(char *word);

int main(void)
{
    char w1[] = "aeiouu";
    CHECK_EQ_INT(countVowelSubstrings(w1), 2);

    char w2[] = "unicornarihan";
    CHECK_EQ_INT(countVowelSubstrings(w2), 0);

    char w3[] = "cuaieuouac";
    CHECK_EQ_INT(countVowelSubstrings(w3), 7);

    char w4[] = "aeiou";
    CHECK_EQ_INT(countVowelSubstrings(w4), 1);

    char w5[] = "aaaaa";
    CHECK_EQ_INT(countVowelSubstrings(w5), 0);

    puts("2062. Count Vowel Substrings of a String: OK");
    return 0;
}
