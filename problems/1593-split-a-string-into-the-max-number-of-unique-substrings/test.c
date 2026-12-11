#include "test_util.h"

int maxUniqueSplit(char *s);

int main(void)
{
    char a[] = "ababccc";
    CHECK_EQ_INT(maxUniqueSplit(a), 5);
    char b[] = "aba";
    CHECK_EQ_INT(maxUniqueSplit(b), 2);
    char c[] = "aa";
    CHECK_EQ_INT(maxUniqueSplit(c), 1);
    char d[] = "abcdefg";
    CHECK_EQ_INT(maxUniqueSplit(d), 7);
    puts("1593. Split a String Into the Max Number of Unique Substrings: OK");
    return 0;
}
