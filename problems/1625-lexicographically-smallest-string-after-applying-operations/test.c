#include "test_util.h"

char *findLexSmallestString(char *s, int a, int b);

int main(void)
{
    char a[] = "5525";
    CHECK_STR_EQ(findLexSmallestString(a, 9, 2), "2050");
    char b[] = "74";
    CHECK_STR_EQ(findLexSmallestString(b, 5, 1), "24");
    char c[] = "0011";
    CHECK_STR_EQ(findLexSmallestString(c, 4, 2), "0011");
    char d[] = "43987654";
    CHECK_STR_EQ(findLexSmallestString(d, 7, 3), "00553311");
    puts("1625. Lexicographically Smallest String After Applying Operations: OK");
    return 0;
}
