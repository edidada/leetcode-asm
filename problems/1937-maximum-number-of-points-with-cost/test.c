#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maxPoints(int **points, int pointsSize, int *pointsColSize);

int main(void)
{
    int r1a[] = {1, 2, 3};
    int r1b[] = {1, 5, 1};
    int r1c[] = {3, 1, 1};
    int *p1[] = {r1a, r1b, r1c};
    int c1[] = {3, 3, 3};
    CHECK_EQ_INT(maxPoints(p1, 3, c1), 9);

    int r2a[] = {1, 5};
    int r2b[] = {2, 3};
    int r2c[] = {4, 2};
    int *p2[] = {r2a, r2b, r2c};
    int c2[] = {2, 2, 2};
    CHECK_EQ_INT(maxPoints(p2, 3, c2), 11);

    int r3a[] = {2, 4, 6};
    int *p3[] = {r3a};
    int c3[] = {3};
    CHECK_EQ_INT(maxPoints(p3, 1, c3), 6);

    int r4a[] = {1, 2};
    int r4b[] = {3, 4};
    int *p4[] = {r4a, r4b};
    int c4[] = {2, 2};
    CHECK_EQ_INT(maxPoints(p4, 2, c4), 6);

    int r5a[] = {5};
    int *p5[] = {r5a};
    int c5[] = {1};
    CHECK_EQ_INT(maxPoints(p5, 1, c5), 5);

    puts("1937. Maximum Number of Points with Cost: OK");
    return 0;
}
