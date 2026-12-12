#include "test_util.h"

int dieSimulator(int n, int *rollMax, int rollMaxSize);

int main(void)
{
    int a[6] = {1, 1, 2, 2, 2, 3};
    CHECK_EQ_INT(dieSimulator(2, a, 6), 34);
    CHECK_EQ_INT(dieSimulator(3, a, 6), 191);
    CHECK_EQ_INT(dieSimulator(1, a, 6), 6);

    int b[6] = {1, 1, 1, 2, 2, 3};
    CHECK_EQ_INT(dieSimulator(2, b, 6), 33);
    CHECK_EQ_INT(dieSimulator(3, b, 6), 181);

    int c[6] = {50, 50, 50, 50, 50, 50};
    CHECK_EQ_INT(dieSimulator(4, c, 6), 1296);
    puts("1223. Dice Roll Simulation: OK");
    return 0;
}