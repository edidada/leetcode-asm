#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumLength(char *s);

int main(void)
{
    static char a1[32];
    static char a2[32];
    static char a3[32];
    static char a4[32];
    static char a5[32];

    strcpy(a1, "aba");
    strcpy(a2, "aa");
    strcpy(a3, "aab");
    strcpy(a4, "abcbb");
    strcpy(a5, "aaaa");

    CHECK_EQ_INT(minimumLength(a1), 3);
    CHECK_EQ_INT(minimumLength(a2), 2);
    CHECK_EQ_INT(minimumLength(a3), 3);
    CHECK_EQ_INT(minimumLength(a4), 3);
    CHECK_EQ_INT(minimumLength(a5), 2);

    puts("3223. Minimum Length of String After Operations: OK");
    return 0;
}
