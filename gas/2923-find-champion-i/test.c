#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findChampion(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r1[] = {0, 1, 1};
    int r2[] = {0, 0, 1};
    int r3[] = {0, 0, 0};
    int *g1[] = {r1, r2, r3};
    int c1[] = {3, 3, 3};
    CHECK_EQ_INT(findChampion(g1, 3, c1), 0);

    int s1[] = {0, 1, 0, 1};
    int s2[] = {0, 0, 0, 1};
    int s3[] = {1, 1, 0, 1};
    int s4[] = {0, 0, 0, 0};
    int *g2[] = {s1, s2, s3, s4};
    int c2[] = {4, 4, 4, 4};
    CHECK_EQ_INT(findChampion(g2, 4, c2), 2);

    int t1[] = {0, 0};
    int t2[] = {1, 0};
    int *g3[] = {t1, t2};
    int c3[] = {2, 2};
    CHECK_EQ_INT(findChampion(g3, 2, c3), 1);

    int u1[] = {0};
    int *g4[] = {u1};
    int c4[] = {1};
    CHECK_EQ_INT(findChampion(g4, 1, c4), 0);

    puts("2923. Find Champion I: OK");
    return 0;
}
