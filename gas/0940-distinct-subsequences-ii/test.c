#include "leetcode.h"
#include "test_util.h"

int distinctSubseqII(char *s);

int main(void)
{
    CHECK_EQ_INT(distinctSubseqII("abc"), 7);
    CHECK_EQ_INT(distinctSubseqII("aba"), 6);
    CHECK_EQ_INT(distinctSubseqII("aaa"), 3);
    CHECK_EQ_INT(distinctSubseqII(""), 0);
    puts("940. Distinct Subsequences II: OK");
    return 0;
}