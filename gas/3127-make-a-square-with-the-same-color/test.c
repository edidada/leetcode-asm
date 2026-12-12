#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canMakeSquare(char **grid, int gridSize, int *gridColSize);

int main(void)
{
    char r0[] = "BWB";
    char r1[] = "BWW";
    char r2[] = "BWB";
    char *g1[] = {r0, r1, r2};
    int c1[] = {3, 3, 3};
    CHECK(canMakeSquare(g1, 3, c1));

    char s0[] = "BWB";
    char s1[] = "WBW";
    char s2[] = "BWB";
    char *g2[] = {s0, s1, s2};
    int c2[] = {3, 3, 3};
    CHECK(!canMakeSquare(g2, 3, c2));

    char t0[] = "BBB";
    char t1[] = "BBB";
    char t2[] = "BBB";
    char *g3[] = {t0, t1, t2};
    int c3[] = {3, 3, 3};
    CHECK(canMakeSquare(g3, 3, c3));

    puts("3127. Make a Square with the Same Color: OK");
    return 0;
}
