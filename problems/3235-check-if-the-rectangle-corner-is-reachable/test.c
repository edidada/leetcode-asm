#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canReachCorner(int X, int Y, int **circles, int circlesSize,
                    int *circlesColSize);

int main(void)
{
    int c1[] = {2, 1, 1};
    int *g1[] = {c1};
    int s1[] = {3};
    CHECK(canReachCorner(3, 4, g1, 1, s1));

    int c2[] = {2, 2, 1};
    int *g2[] = {c2};
    int s2[] = {3};
    CHECK(!canReachCorner(3, 3, g2, 1, s2));

    int c3[] = {2, 1, 1};
    int c4[] = {1, 2, 1};
    int *g3[] = {c3, c4};
    int s3[] = {3, 3};
    CHECK(!canReachCorner(3, 4, g3, 2, s3));

    int c5[] = {2, 1, 1};
    int *g4[] = {c5};
    int s4[] = {3};
    CHECK(canReachCorner(3, 3, g4, 1, s4));

    int c6[] = {1, 1, 1};
    int *g5[] = {c6};
    int s5[] = {3};
    CHECK(!canReachCorner(3, 3, g5, 1, s5));

    puts("3235. Check if the Rectangle Corner Is Reachable: OK");
    return 0;
}
