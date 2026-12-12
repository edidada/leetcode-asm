#include <stdbool.h>
#include "test_util.h"

char *trimTrailingVowels(char *s);

int main(void)
{
    char a[] = "idea";
    CHECK_STR_EQ(trimTrailingVowels(a), "id");
    char b[] = "aeiou";
    CHECK_STR_EQ(trimTrailingVowels(b), "");
    char c[] = "bcd";
    CHECK_STR_EQ(trimTrailingVowels(c), "bcd");
    char d[] = "ab";
    CHECK_STR_EQ(trimTrailingVowels(d), "ab");
    char e[] = "uo";
    CHECK_STR_EQ(trimTrailingVowels(e), "");

    puts("3856. Trim Trailing Vowels: OK");
    return 0;
}