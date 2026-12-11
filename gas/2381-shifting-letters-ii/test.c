#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *shiftingLetters(char *s, int **shifts, int shiftsSize, int *shiftsColSize);

int main(void)
{
    char s1[] = "abc";
    int x0[] = {0, 1, 0};
    int x1[] = {1, 2, 1};
    int x2[] = {0, 2, 1};
    int *shifts1[] = {x0, x1, x2};
    int cols1[] = {3, 3, 3};
    CHECK_STR_EQ(shiftingLetters(s1, shifts1, 3, cols1), "ace");

    char s2[] = "dztz";
    int y0[] = {0, 0, 0};
    int y1[] = {1, 1, 1};
    int *shifts2[] = {y0, y1};
    int cols2[] = {3, 3};
    CHECK_STR_EQ(shiftingLetters(s2, shifts2, 2, cols2), "catz");

    char s3[] = "a";
    int z0[] = {0, 0, 0};
    int *shifts3[] = {z0};
    int cols3[] = {3};
    CHECK_STR_EQ(shiftingLetters(s3, shifts3, 1, cols3), "z");

    char s4[] = "z";
    int w0[] = {0, 0, 1};
    int *shifts4[] = {w0};
    int cols4[] = {3};
    CHECK_STR_EQ(shiftingLetters(s4, shifts4, 1, cols4), "a");

    puts("2381. Shifting Letters II: OK");
    return 0;
}
