#include "test_util.h"

int minCostToMoveChips(int *position, int positionSize);

int main(void)
{
    int a[3] = {1, 2, 3};
    CHECK_EQ_INT(minCostToMoveChips(a, 3), 1);

    int b[3] = {2, 2, 2};
    CHECK_EQ_INT(minCostToMoveChips(b, 3), 0);

    int c[3] = {1, 1000000000, 3};
    CHECK_EQ_INT(minCostToMoveChips(c, 3), 1);

    int d[4] = {2, 4, 6, 8};
    CHECK_EQ_INT(minCostToMoveChips(d, 4), 0);
    puts("1217. Minimum Cost to Move Chips to The Same Position: OK");
    return 0;
}