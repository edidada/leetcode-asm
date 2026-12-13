#include "test_util.h"

int findSubstringInWraproundString(char *p);

int main(void)
{
    {
        char s[] = "a";
        CHECK_EQ_INT(findSubstringInWraproundString(s), 1);
    }
    {
        char s[] = "cac";
        CHECK_EQ_INT(findSubstringInWraproundString(s), 2);
    }
    {
        char s[] = "zab";
        CHECK_EQ_INT(findSubstringInWraproundString(s), 6);
    }
    {
        char s[] = "abcdefghijklmnopqrstuvwxyz";
        CHECK_EQ_INT(findSubstringInWraproundString(s), 351);
    }

    puts("467. Unique Substrings in Wraparound String: OK");
    return 0;
}