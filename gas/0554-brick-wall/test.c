#include <stdio.h>
#include "test_util.h"

int leastBricks(int **wall, int wallSize, int *wallColSize);

int main(void)
{
    {
        int r0[] = {1, 2, 2, 1};
        int r1[] = {3, 1, 2};
        int r2[] = {1, 3, 2};
        int r3[] = {2, 4};
        int r4[] = {3, 1, 2};
        int r5[] = {1, 3, 1, 1};
        int *w[] = {r0, r1, r2, r3, r4, r5};
        int cols[] = {4, 3, 3, 2, 3, 4};
        CHECK_EQ_INT(leastBricks(w, 6, cols), 2);
    }
    {
        int r0[] = {1};
        int r1[] = {1};
        int *w[] = {r0, r1};
        int cols[] = {1, 1};
        CHECK_EQ_INT(leastBricks(w, 2, cols), 2);
    }
    {
        int r0[] = {100000000, 100000000};
        int r1[] = {100000000, 100000000};
        int *w[] = {r0, r1};
        int cols[] = {2, 2};
        CHECK_EQ_INT(leastBricks(w, 2, cols), 0);
    }
    puts("554. Brick Wall: OK");
    return 0;
}