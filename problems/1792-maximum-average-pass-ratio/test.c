#include <math.h>
#include "test_util.h"

double maxAverageRatio(int **classes, int classesSize, int *classesColSize, int extraStudents);

static int near(double a, double b) { return fabs(a - b) < 1e-5; }

int main(void)
{
    int r1[3][2] = {{1, 2}, {3, 5}, {2, 2}};
    int *c1[3] = {r1[0], r1[1], r1[2]};
    int col = 2;
    CHECK(near(maxAverageRatio(c1, 3, &col, 2), 0.78333));

    int r2[1][2] = {{2, 4}};
    int *c2[1] = {r2[0]};
    CHECK(near(maxAverageRatio(c2, 1, &col, 1), 0.6));

    puts("1792. Maximum Average Pass Ratio: OK");
    return 0;
}
