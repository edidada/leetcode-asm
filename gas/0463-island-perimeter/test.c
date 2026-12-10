#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int r1[] = {0, 1, 0, 0};
    int r2[] = {1, 1, 1, 0};
    int r3[] = {0, 1, 0, 0};
    int r4[] = {1, 1, 0, 0};
    int *g1[] = {r1, r2, r3, r4};
    int c1[] = {4, 4, 4, 4};
    CHECK_EQ_INT(islandPerimeter(g1, 4, c1), 16);

    int s1[] = {1};
    int *g2[] = {s1};
    int c2[] = {1};
    CHECK_EQ_INT(islandPerimeter(g2, 1, c2), 4);

    int s2[] = {1, 1};
    int *g3[] = {s2};
    int c3[] = {2};
    CHECK_EQ_INT(islandPerimeter(g3, 1, c3), 6);

    int s3[] = {1, 0, 1};
    int *g4[] = {s3};
    int c4[] = {3};
    CHECK_EQ_INT(islandPerimeter(g4, 1, c4), 8);

    puts("463. Island Perimeter: OK");
    return 0;
}
