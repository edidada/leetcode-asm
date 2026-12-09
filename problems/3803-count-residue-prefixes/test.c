#include <stdbool.h>
#include "test_util.h"

int residuePrefixes(char *s);

int main(void)
{
    char a[] = "abc";
    CHECK_EQ_INT(residuePrefixes(a), 2);
    char b[] = "dd";
    CHECK_EQ_INT(residuePrefixes(b), 1);
    char c[] = "a";
    CHECK_EQ_INT(residuePrefixes(c), 1);
    char d[] = "abcd";
    CHECK_EQ_INT(residuePrefixes(d), 2);
    char e[] = "aaaa";
    CHECK_EQ_INT(residuePrefixes(e), 2);

    puts("3803. Count Residue Prefixes: OK");
    return 0;
}