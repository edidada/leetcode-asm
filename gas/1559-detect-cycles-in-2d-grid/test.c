#include <stdbool.h>
#include "test_util.h"

bool containsCycle(char **grid, int gridSize, int *gridColSize);

int main(void)
{
    char a0[] = "aaaa", a1[] = "abba", a2[] = "abba", a3[] = "aaaa";
    char *g1[] = {a0, a1, a2, a3};
    int c1[] = {4, 4, 4, 4};
    CHECK(containsCycle(g1, 4, c1));

    char b0[] = "aaaa", b1[] = "aaaa", b2[] = "aaaa";
    char *g2[] = {b0, b1, b2};
    int c2[] = {4, 4, 4};
    CHECK(containsCycle(g2, 3, c2));

    char d0[] = "abbb", d1[] = "abbb", d2[] = "abbb";
    char *g3[] = {d0, d1, d2};
    int c3[] = {4, 4, 4};
    CHECK(containsCycle(g3, 3, c3));

    char e0[] = "abb";
    char *g4[] = {e0};
    int c4[] = {3};
    CHECK(!containsCycle(g4, 1, c4));

    puts("1559. Detect Cycles in 2D Grid: OK");
    return 0;
}
