#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long countOfSubstrings(char *word, int k);

int main(void)
{
    CHECK_EQ_INT(countOfSubstrings("aeiou", 0), 1);
    CHECK_EQ_INT(countOfSubstrings("aeioqq", 1), 0);
    CHECK_EQ_INT(countOfSubstrings("ieaouqqieaouqq", 1), 3);
    CHECK_EQ_INT(countOfSubstrings("buoeia", 1), 1);
    CHECK_EQ_INT(countOfSubstrings("aeiouqq", 2), 1);
    CHECK_EQ_INT(countOfSubstrings("aaaaa", 1), 0);
    CHECK_EQ_INT(countOfSubstrings("uaeio", 0), 1);

    puts("3306. Count of Substrings Containing Every Vowel and K Consonants II: OK");
    return 0;
}
