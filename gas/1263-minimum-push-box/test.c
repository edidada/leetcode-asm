#include "test_util.h"

int minPushBox(char **grid, int gridSize, int *gridColSize);

int main(void)
{
    char *g1[6] = {"######", "#T####", "#..B.#", "#.##.#", "#...S#", "######"};
    int c1 = 6;
    CHECK_EQ_INT(minPushBox(g1, 6, &c1), 3);

    char *g2[6] = {"######", "#T####", "#..B.#", "####.#", "#...S#", "######"};
    int c2 = 6;
    CHECK_EQ_INT(minPushBox(g2, 6, &c2), -1);

    char *g3[6] = {"##...", "...B.", "###..", "T...S", ".#.#.", ".#.#."};
    int c3 = 5;
    CHECK_EQ_INT(minPushBox(g3, 6, &c3), 5);
    puts("1263. Minimum Push Box: OK");
    return 0;
}