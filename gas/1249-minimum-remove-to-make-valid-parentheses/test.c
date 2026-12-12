#include "test_util.h"

char *minRemoveToMakeValid(char *s);

int main(void)
{
    char a[] = "lee(t(c)o)de)";
    CHECK_STR_EQ(minRemoveToMakeValid(a), "lee(t(c)o)de");

    char b[] = "a)b(c)d";
    CHECK_STR_EQ(minRemoveToMakeValid(b), "ab(c)d");

    char c[] = "))((";
    CHECK_STR_EQ(minRemoveToMakeValid(c), "");

    char d[] = "(((a)))";
    CHECK_STR_EQ(minRemoveToMakeValid(d), "(((a)))");
    puts("1249. Minimum Remove to Make Valid Parentheses: OK");
    return 0;
}