#include <stdbool.h>
#include "test_util.h"

char *sortVowels(char *s);

int main(void)
{
    CHECK_STR_EQ(sortVowels("lEetcOde"), "lEOtcede");
    CHECK_STR_EQ(sortVowels("lYmpH"), "lYmpH");
    CHECK_STR_EQ(sortVowels("aeiou"), "aeiou");
    CHECK_STR_EQ(sortVowels("uoiea"), "aeiou");
    CHECK_STR_EQ(sortVowels(""), "");

    puts("2785. Sort Vowels in a String: OK");
    return 0;
}