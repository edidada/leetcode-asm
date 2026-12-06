#include "test_util.h"

char *resultingString(char *s);

int main(void)
{
    static char a[32];
    static char b[32];
    static char c[32];
    static char d[32];

    strcpy(a, "abc");
    strcpy(b, "adcb");
    strcpy(c, "zadb");
    strcpy(d, "aaaa");

    CHECK_STR_EQ(resultingString(a), "c");
    CHECK_STR_EQ(resultingString(b), "");
    CHECK_STR_EQ(resultingString(c), "db");
    CHECK_STR_EQ(resultingString(d), "aaaa");

    puts("3561. Resulting String After Adjacent Removals: OK");
    return 0;
}
