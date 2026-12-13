#include "test_util.h"

int calculateMinimumHP(int **dungeon, int dungeonSize, int *dungeonColSize);

int main(void)
{
    {
        int r0[] = {-2, -3, 3};
        int r1[] = {-5, -10, 1};
        int r2[] = {10, 30, -5};
        int *d[] = {r0, r1, r2};
        int c[] = {3, 3, 3};
        CHECK_EQ_INT(calculateMinimumHP(d, 3, c), 7);
    }
    {
        int r0[] = {0};
        int *d[] = {r0};
        int c[] = {1};
        CHECK_EQ_INT(calculateMinimumHP(d, 1, c), 1);
    }
    {
        int r0[] = {-3, 5};
        int *d[] = {r0};
        int c[] = {2};
        CHECK_EQ_INT(calculateMinimumHP(d, 1, c), 4);
    }

    puts("174. Dungeon Game: OK");
    return 0;
}