#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumRemovals(char *s, char *p, int *removable, int removableSize);

int main(void)
{
    char s1[] = "abcacb";
    int r1[] = {3, 1, 0};
    CHECK_EQ_INT(maximumRemovals(s1, "ab", r1, 3), 2);

    char s2[] = "abcbddddd";
    int r2[] = {3, 2, 1, 4, 5, 6};
    CHECK_EQ_INT(maximumRemovals(s2, "abcd", r2, 6), 1);

    char s3[] = "abcab";
    int r3[] = {0, 1, 2};
    CHECK_EQ_INT(maximumRemovals(s3, "abc", r3, 3), 0);

    char s4[] = "abc";
    int r4[] = {1, 2};
    CHECK_EQ_INT(maximumRemovals(s4, "a", r4, 2), 2);

    char s5[] = "abc";
    int r5[] = {0, 1, 2};
    CHECK_EQ_INT(maximumRemovals(s5, "abc", r5, 3), 0);

    puts("1898. Maximum Number of Removable Characters: OK");
    return 0;
}
