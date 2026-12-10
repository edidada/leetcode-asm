#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *maximumNumber(char *num, int changeSize, int *change);

int main(void)
{
    char s1[] = "132";
    int c1[] = {0, 9, 5, 9, 4, 5, 6, 7, 8, 9};
    CHECK_STR_EQ(maximumNumber(s1, 10, c1), "995");

    char s2[] = "1234";
    int c2[] = {0, 9, 9, 9, 9, 0, 0, 0, 0, 0};
    CHECK_STR_EQ(maximumNumber(s2, 10, c2), "9999");

    char s3[] = "999";
    int c3[] = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0};
    CHECK_STR_EQ(maximumNumber(s3, 10, c3), "999");

    char s4[] = "123";
    int c4[] = {0, 1, 1, 1, 1, 1, 1, 1, 1, 1};
    CHECK_STR_EQ(maximumNumber(s4, 10, c4), "123");

    char s5[] = "122";
    int c5[] = {0, 2, 8, 0, 0, 0, 0, 0, 0, 0};
    CHECK_STR_EQ(maximumNumber(s5, 10, c5), "288");

    puts("1946. Largest Number After Mutating Substring: OK");
    return 0;
}
