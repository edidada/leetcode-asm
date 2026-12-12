#include <math.h>
#include "test_util.h"

double averageWaitingTime(int **customers, int customersSize, int *customersColSize);

static int near(double a, double b) { return fabs(a - b) < 1e-6; }

int main(void)
{
    int r1[3][2] = {{1, 2}, {2, 5}, {4, 3}};
    int *c1[3] = {r1[0], r1[1], r1[2]};
    int col = 2;
    CHECK(near(averageWaitingTime(c1, 3, &col), 5.0));

    int r2[4][2] = {{5, 2}, {5, 4}, {10, 3}, {20, 1}};
    int *c2[4] = {r2[0], r2[1], r2[2], r2[3]};
    CHECK(near(averageWaitingTime(c2, 4, &col), 3.25));

    puts("1701. Average Waiting Time: OK");
    return 0;
}
