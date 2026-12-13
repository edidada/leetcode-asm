#include <stdio.h>
#include <stdbool.h>
#include "test_util.h"

bool validSquare(int *p1, int p1Size, int *p2, int p2Size,
                 int *p3, int p3Size, int *p4, int p4Size);

static void ck(int *a, int *b, int *c, int *d, bool want)
{
    CHECK_EQ_INT(validSquare(a, 2, b, 2, c, 2, d, 2) ? 1 : 0, want ? 1 : 0);
}

int main(void)
{
    int a[] = {0, 0}, b[] = {1, 1}, c[] = {1, 0}, d[] = {0, 1};
    int e[] = {0, 0}, f[] = {1, 1}, g[] = {1, 0}, h[] = {0, 1};
    int i[] = {0, 0}, j[] = {0, 0}, k[] = {1, 0}, l[] = {0, 1};
    ck(a, b, c, d, true);
    ck(e, f, g, h, true);
    ck(i, j, k, l, false);
    puts("593. Valid Square: OK");
    return 0;
}