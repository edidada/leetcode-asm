#include "test_util.h"

int minScoreTriangulation(int *values, int valuesSize);

int main(void)
{
    int a[3] = {1, 2, 3};
    CHECK_EQ_INT(minScoreTriangulation(a, 3), 6);
    int b[4] = {3, 7, 4, 5};
    CHECK_EQ_INT(minScoreTriangulation(b, 4), 144);
    int c[6] = {1, 3, 1, 4, 1, 5};
    CHECK_EQ_INT(minScoreTriangulation(c, 6), 13);
    int d[5] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(minScoreTriangulation(d, 5), 24);
    puts("1039. Minimum Score Triangulation of Polygon: OK");
    return 0;
}