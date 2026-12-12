#include "test_util.h"

int *numMovesStones(int a, int b, int c, int *returnSize);

static void expect(int a, int b, int c, int e0, int e1)
{
    int n = 0;
    int *r = numMovesStones(a, b, c, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_EQ_INT(r[0], e0);
    CHECK_EQ_INT(r[1], e1);
    free(r);
}

int main(void)
{
    expect(1, 2, 5, 1, 2);
    expect(4, 3, 2, 0, 0);
    expect(3, 5, 1, 1, 2);
    expect(1, 3, 9, 1, 6);
    expect(2, 4, 6, 1, 2);
    expect(10, 11, 13, 1, 1);
    puts("1033. Moving Stones Until Consecutive: OK");
    return 0;
}