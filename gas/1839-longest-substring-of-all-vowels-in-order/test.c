#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int longestBeautifulSubstring(char *word);

int main(void)
{
    char a1[] = "aeiaaioaaaaeiiiiouuuooaauuaeiu";
    CHECK_EQ_INT(longestBeautifulSubstring(a1), 13);

    char a2[] = "aeeeiiiioooauuuaeiou";
    CHECK_EQ_INT(longestBeautifulSubstring(a2), 5);

    char a3[] = "a";
    CHECK_EQ_INT(longestBeautifulSubstring(a3), 0);

    char a4[] = "aeiou";
    CHECK_EQ_INT(longestBeautifulSubstring(a4), 5);

    char a5[] = "aaaaa";
    CHECK_EQ_INT(longestBeautifulSubstring(a5), 0);

    char a6[] = "aeiouu";
    CHECK_EQ_INT(longestBeautifulSubstring(a6), 6);

    char a7[] = "uaeiou";
    CHECK_EQ_INT(longestBeautifulSubstring(a7), 5);

    puts("1839. Longest Substring Of All Vowels in Order: OK");
    return 0;
}
