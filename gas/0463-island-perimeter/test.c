#include "test_util.h"

int islandPerimeter(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    {
        int r0[] = {0, 1, 0, 0};
        int r1[] = {1, 1, 1, 0};
        int r2[] = {0, 1, 0, 0};
        int r3[] = {1, 1, 0, 0};
        int *g[] = {r0, r1, r2, r3};
        int c[] = {4, 4, 4, 4};
        CHECK_EQ_INT(islandPerimeter(g, 4, c), 16);
    }
    {
        int r0[] = {1};
        int *g[] = {r0};
        int c[] = {1};
        CHECK_EQ_INT(islandPerimeter(g, 1, c), 4);
    }
    {
        int r0[] = {1, 0};
        int r1[] = {0, 1};
        int *g[] = {r0, r1};
        int c[] = {2, 2};
        CHECK_EQ_INT(islandPerimeter(g, 2, c), 8);
    }

    puts("463. Island Perimeter: OK");
    return 0;
}