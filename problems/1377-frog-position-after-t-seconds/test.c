#include <math.h>
#include "test_util.h"

double frogPosition(int n, int **edges, int edgesSize, int *edgesColSize, int t, int target);
#define E2(a, b) (int[2]){a, b}

static void chk(double got, double want)
{
    CHECK(fabs(got - want) < 1e-5);
}

int main(void)
{
    int *e1[] = {E2(1, 2), E2(1, 3), E2(1, 7), E2(2, 4), E2(2, 6), E2(3, 5)};
    int c1[6] = {2, 2, 2, 2, 2, 2};
    chk(frogPosition(7, e1, 6, c1, 2, 4), 0.16666666666666666);
    chk(frogPosition(7, e1, 6, c1, 1, 7), 0.3333333333333333);
    chk(frogPosition(7, e1, 6, c1, 20, 6), 0.16666666666666666);

    int *e2[] = {E2(2, 1), E2(3, 2), E2(4, 1), E2(5, 1), E2(6, 4), E2(7, 2), E2(8, 7)};
    int c2[7] = {2, 2, 2, 2, 2, 2, 2};
    chk(frogPosition(8, e2, 7, c2, 7, 7), 0.0);
    puts("1377. Frog Position After T Seconds: OK");
    return 0;
}