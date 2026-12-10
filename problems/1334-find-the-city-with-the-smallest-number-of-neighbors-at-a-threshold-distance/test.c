#include "test_util.h"

int findTheCity(int n, int **edges, int edgesSize, int *edgesColSize, int distanceThreshold);

int main(void)
{
    int e1a[3] = {0, 1, 3};
    int e1b[3] = {1, 2, 1};
    int e1c[3] = {1, 3, 4};
    int e1d[3] = {2, 3, 1};
    int *ed1[4] = {e1a, e1b, e1c, e1d};
    int cs1[4] = {3, 3, 3, 3};
    CHECK_EQ_INT(findTheCity(4, ed1, 4, cs1, 4), 3);

    int e2a[3] = {0, 1, 2};
    int e2b[3] = {0, 4, 8};
    int e2c[3] = {1, 2, 3};
    int e2d[3] = {1, 4, 2};
    int e2e[3] = {2, 3, 1};
    int e2f[3] = {3, 4, 1};
    int *ed2[6] = {e2a, e2b, e2c, e2d, e2e, e2f};
    int cs2[6] = {3, 3, 3, 3, 3, 3};
    CHECK_EQ_INT(findTheCity(5, ed2, 6, cs2, 2), 0);

    int *ed3[1] = {0};
    int cs3[1] = {3};
    CHECK_EQ_INT(findTheCity(2, ed3, 0, cs3, 5), 1);
    puts("1334. Find the City With the Smallest Number of Neighbors at a Threshold Distance: OK");
    return 0;
}