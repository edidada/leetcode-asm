#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int vowelStrings(char **words, int wordsSize, int left, int right);

int main(void)
{
    char *w1[] = {"are", "amy", "u"};
    CHECK_EQ_INT(vowelStrings(w1, 3, 0, 2), 2);

    char *w2[] = {"hey", "aeo", "mu", "ooo", "artro"};
    CHECK_EQ_INT(vowelStrings(w2, 5, 1, 4), 3);

    char *w3[] = {"a", "e", "i"};
    CHECK_EQ_INT(vowelStrings(w3, 3, 0, 2), 3);

    char *w4[] = {"x", "y", "z"};
    CHECK_EQ_INT(vowelStrings(w4, 3, 0, 2), 0);

    char *w5[] = {"apple", "orange", "umbrella", "idea"};
    CHECK_EQ_INT(vowelStrings(w5, 4, 1, 1), 1);

    puts("2586. Count the Number of Vowel Strings in Range: OK");
    return 0;
}
