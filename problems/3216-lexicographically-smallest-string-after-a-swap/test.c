#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *getSmallestString(char *s);

int main(void)
{
    static char a1[16];
    static char a2[16];
    static char a3[16];
    static char a4[16];
    static char a5[16];

    strcpy(a1, "45320");
    strcpy(a2, "001");
    strcpy(a3, "10");
    strcpy(a4, "31");
    strcpy(a5, "22");

    CHECK_STR_EQ(getSmallestString(a1), "43520");
    CHECK_STR_EQ(getSmallestString(a2), "001");
    CHECK_STR_EQ(getSmallestString(a3), "10");
    CHECK_STR_EQ(getSmallestString(a4), "13");
    CHECK_STR_EQ(getSmallestString(a5), "22");

    puts("3216. Lexicographically Smallest String After a Swap: OK");
    return 0;
}
