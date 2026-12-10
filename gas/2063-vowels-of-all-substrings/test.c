#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long countVowels(char *word);

int main(void)
{
    char a1[] = "aba";
    CHECK_EQ_INT(countVowels(a1), 6);

    char a2[] = "abc";
    CHECK_EQ_INT(countVowels(a2), 3);

    char a3[] = "ltcd";
    CHECK_EQ_INT(countVowels(a3), 0);

    char a4[] = "aeiou";
    CHECK_EQ_INT(countVowels(a4), 35);

    char a5[] = "AEIOU";
    CHECK_EQ_INT(countVowels(a5), 35);

    char a6[] = "b";
    CHECK_EQ_INT(countVowels(a6), 0);

    puts("2063. Vowels of All Substrings: OK");
    return 0;
}
