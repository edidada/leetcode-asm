#include <stdbool.h>
#include "test_util.h"

int firstMatchingIndex(char *s);

int main(void)
{
    char a[] = "abcacbd";
    CHECK_EQ_INT(firstMatchingIndex(a), 1);
    char b[] = "abc";
    CHECK_EQ_INT(firstMatchingIndex(b), 1);
    char c[] = "abcd";
    CHECK_EQ_INT(firstMatchingIndex(c), -1);
    char d[] = "a";
    CHECK_EQ_INT(firstMatchingIndex(d), 0);
    char e[] = "aa";
    CHECK_EQ_INT(firstMatchingIndex(e), 0);

    puts("3884. First Matching Character From Both Ends: OK");
    return 0;
}