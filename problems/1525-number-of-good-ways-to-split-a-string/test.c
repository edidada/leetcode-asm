#include "test_util.h"

int numSplits(char *s);

int main(void)
{
    char a[] = "aacaba";
    CHECK_EQ_INT(numSplits(a), 2);
    char b[] = "abcd";
    CHECK_EQ_INT(numSplits(b), 1);
    char c[] = "aaaaa";
    CHECK_EQ_INT(numSplits(c), 4);
    char d[] = "ab";
    CHECK_EQ_INT(numSplits(d), 1);
    char e[] = "a";
    CHECK_EQ_INT(numSplits(e), 0);
    puts("1525. Number of Good Ways to Split a String: OK");
    return 0;
}
