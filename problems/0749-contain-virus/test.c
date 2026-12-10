#include <stdbool.h>
#include "test_util.h"

int containVirus(int **isInfected, int isInfectedSize, int *isInfectedColSize);

int main(void)
{
    int s0[1] = {1};
    int *g1[1] = {s0};
    int cs1[1] = {1};
    CHECK_EQ_INT(containVirus(g1, 1, cs1), 0);

    int r0[3] = {0, 1, 0};
    int *g2[1] = {r0};
    int cs2[1] = {3};
    CHECK_EQ_INT(containVirus(g2, 1, cs2), 2);

    int t0[3] = {1,1,1};
    int t1[3] = {1,0,1};
    int t2[3] = {1,1,1};
    int *g3[3] = {t0, t1, t2};
    int cs3[1] = {3};
    CHECK_EQ_INT(containVirus(g3, 3, cs3), 1);

    puts("749. Contain Virus: OK");
    return 0;
}