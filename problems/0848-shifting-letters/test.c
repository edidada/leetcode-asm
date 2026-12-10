#include "test_util.h"

char *shiftingLetters(char *s, int *shifts, int shiftsSize);

int main(void)
{
    char a[] = "abc";
    int sa[] = {3, 5, 9};
    CHECK_STR_EQ(shiftingLetters(a, sa, 3), "rpl");
    char b[] = "aaa";
    int sb[] = {1, 2, 3};
    CHECK_STR_EQ(shiftingLetters(b, sb, 3), "gfd");
    char c[] = "z";
    int sc[] = {1};
    CHECK_STR_EQ(shiftingLetters(c, sc, 1), "a");
    puts("848. Shifting Letters: OK");
    return 0;
}