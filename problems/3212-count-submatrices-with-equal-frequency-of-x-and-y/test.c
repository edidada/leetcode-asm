#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfSubmatrices(char **grid, int gridSize, int *gridColSize);

int main(void)
{
    char r0[] = "XY.";
    char r1[] = "Y..";
    char *g1[] = {r0, r1};
    int c1[] = {3, 3};

    char s0[] = "XX";
    char s1[] = "XY";
    char *g2[] = {s0, s1};
    int c2[] = {2, 2};

    char t0[] = "..";
    char t1[] = "..";
    char *g3[] = {t0, t1};
    int c3[] = {2, 2};

    char u0[] = "XY";
    char u1[] = "YX";
    char *g4[] = {u0, u1};
    int c4[] = {2, 2};

    char v0[] = "X";
    char *g5[] = {v0};
    int c5[] = {1};

    CHECK_EQ_INT(numberOfSubmatrices(g1, 2, c1), 3);
    CHECK_EQ_INT(numberOfSubmatrices(g2, 2, c2), 0);
    CHECK_EQ_INT(numberOfSubmatrices(g3, 2, c3), 0);
    CHECK_EQ_INT(numberOfSubmatrices(g4, 2, c4), 3);
    CHECK_EQ_INT(numberOfSubmatrices(g5, 1, c5), 0);

    puts("3212. Count Submatrices With Equal Frequency of X and Y: OK");
    return 0;
}
