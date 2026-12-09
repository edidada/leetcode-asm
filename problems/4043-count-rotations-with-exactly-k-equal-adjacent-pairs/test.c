#include <stdbool.h>
#include "test_util.h"

int countRotations(char *s, int k);

int main(void)
{
    char a[] = "aab";
    CHECK_EQ_INT(countRotations(a, 1), 2);
    CHECK_EQ_INT(countRotations(a, 0), 1);
    char b[] = "aaaa";
    CHECK_EQ_INT(countRotations(b, 3), 4);
    CHECK_EQ_INT(countRotations(b, 2), 0);
    char c[] = "ab";
    CHECK_EQ_INT(countRotations(c, 0), 2);
    char d[] = "a";
    CHECK_EQ_INT(countRotations(d, 0), 1);
    CHECK_EQ_INT(countRotations(d, 1), 0);

    puts("4043. Count Rotations With Exactly K Equal Adjacent Pairs: OK");
    return 0;
}