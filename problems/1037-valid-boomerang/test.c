#include <stdbool.h>
#include "test_util.h"

bool isBoomerang(int **points, int pointsSize, int *pointsColSize);

int main(void)
{
    int p0[] = {1, 1}, p1[] = {2, 3}, p2[] = {3, 2};
    int *a[] = {p0, p1, p2};
    int ca[3] = {2, 2, 2};
    CHECK_EQ_INT(isBoomerang(a, 3, ca), 1);

    int q0[] = {1, 1}, q1[] = {2, 2}, q2[] = {3, 3};
    int *b[] = {q0, q1, q2};
    CHECK_EQ_INT(isBoomerang(b, 3, ca), 0);

    int r0[] = {0, 0}, r1[] = {1, 1}, r2[] = {1, 0};
    int *c[] = {r0, r1, r2};
    CHECK_EQ_INT(isBoomerang(c, 3, ca), 1);

    int s0[] = {0, 1}, s1[] = {0, 1}, s2[] = {0, 1};
    int *d[] = {s0, s1, s2};
    CHECK_EQ_INT(isBoomerang(d, 3, ca), 0);

    puts("1037. Valid Boomerang: OK");
    return 0;
}