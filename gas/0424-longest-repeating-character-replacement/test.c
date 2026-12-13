#include "test_util.h"

int characterReplacement(char *s, int k);

int main(void)
{
    {
        char s[] = "ABAB";
        CHECK_EQ_INT(characterReplacement(s, 2), 4);
    }
    {
        char s[] = "AABABBA";
        CHECK_EQ_INT(characterReplacement(s, 1), 4);
    }
    {
        char s[] = "AAAA";
        CHECK_EQ_INT(characterReplacement(s, 0), 4);
    }

    puts("424. Longest Repeating Character Replacement: OK");
    return 0;
}