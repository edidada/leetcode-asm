#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int countVowelStrings(int n);

int main(void)
{
    CHECK_EQ_INT(countVowelStrings(1), 5);
    CHECK_EQ_INT(countVowelStrings(2), 15);
    CHECK_EQ_INT(countVowelStrings(3), 35);
    CHECK_EQ_INT(countVowelStrings(4), 70);
    CHECK_EQ_INT(countVowelStrings(33), 66045);
    CHECK_EQ_INT(countVowelStrings(50), 316251);

    puts("1641. Count Sorted Vowel Strings: OK");
    return 0;
}
