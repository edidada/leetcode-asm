#include "test_util.h"

int minReorder(int n, int **connections, int connectionsSize, int *connectionsColSize);

int main(void)
{
    int a0[] = {0, 1}, a1[] = {1, 3}, a2[] = {2, 3}, a3[] = {4, 0}, a4[] = {4, 5};
    int *g1[] = {a0, a1, a2, a3, a4};
    int c1[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(minReorder(6, g1, 5, c1), 3);

    int b0[] = {1, 0}, b1[] = {1, 2}, b2[] = {3, 2}, b3[] = {3, 4};
    int *g2[] = {b0, b1, b2, b3};
    int c2[] = {2, 2, 2, 2};
    CHECK_EQ_INT(minReorder(5, g2, 4, c2), 2);

    int d0[] = {1, 0}, d1[] = {2, 0};
    int *g3[] = {d0, d1};
    int c3[] = {2, 2};
    CHECK_EQ_INT(minReorder(3, g3, 2, c3), 0);

    int e0[] = {0, 1}, e1[] = {0, 2};
    int *g4[] = {e0, e1};
    int c4[] = {2, 2};
    CHECK_EQ_INT(minReorder(3, g4, 2, c4), 2);

    puts("1466. Reorder Routes to Make All Paths Lead to the City Zero: OK");
    return 0;
}
