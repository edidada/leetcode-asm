#include <stdbool.h>
#include "test_util.h"

bool escapeGhosts(int **ghosts, int ghostsSize, int *ghostsColSize,
                  int *target, int targetSize);

int main(void)
{
    int g1[2] = {1, 0};
    int g2[2] = {0, 3};
    int *gs[2] = {g1, g2};
    int cs[1] = {2};
    int t1[2] = {0, 1};
    CHECK_EQ_INT(escapeGhosts(gs, 2, cs, t1, 2), 0);

    int h1[2] = {5, 5};
    int *hs[1] = {h1};
    int t2[2] = {2, 0};
    CHECK_EQ_INT(escapeGhosts(hs, 1, cs, t2, 2), 1);

    int h2[2] = {2, 0};
    int *hs2[1] = {h2};
    int t3[2] = {1, 0};
    CHECK_EQ_INT(escapeGhosts(hs2, 1, cs, t3, 2), 0);
    puts("789. Escape The Ghosts: OK");
    return 0;
}