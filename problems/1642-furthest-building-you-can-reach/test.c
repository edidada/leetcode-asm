#include "test_util.h"

int furthestBuilding(int *heights, int heightsSize, int bricks, int ladders);

int main(void)
{
    int a[] = {4, 2, 7, 6, 9, 14, 12};
    CHECK_EQ_INT(furthestBuilding(a, 7, 5, 1), 4);

    int b[] = {4, 12, 2, 7, 6, 9, 14, 12};
    CHECK_EQ_INT(furthestBuilding(b, 8, 5, 2), 5);

    int c[] = {14, 3, 19, 3};
    CHECK_EQ_INT(furthestBuilding(c, 4, 5, 1), 3);

    int d[] = {1, 2};
    CHECK_EQ_INT(furthestBuilding(d, 2, 0, 0), 0);

    int e[] = {1, 5, 1, 2, 3, 4, 100};
    CHECK_EQ_INT(furthestBuilding(e, 7, 6, 1), 5);

    puts("1642. Furthest Building You Can Reach: OK");
    return 0;
}
