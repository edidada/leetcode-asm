#include "test_util.h"

int longestPath(int *parent, int parentSize, char *s);

int main(void)
{
    int p1[] = {-1, 0, 0, 1, 1, 2};
    CHECK_EQ_INT(longestPath(p1, 6, "abacbe"), 3);

    int p2[] = {-1, 0, 0, 0};
    CHECK_EQ_INT(longestPath(p2, 4, "aabc"), 3);

    int p3[] = {-1};
    CHECK_EQ_INT(longestPath(p3, 1, "a"), 1);

    puts("2246. Longest Path With Different Adjacent Characters: OK");
    return 0;
}
