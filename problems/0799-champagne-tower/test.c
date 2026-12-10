#include <stdbool.h>
#include "test_util.h"

double champagneTower(int poured, int query_row, int query_glass);

int main(void)
{
    CHECK(champagneTower(1, 0, 0) > 0.999 && champagneTower(1, 0, 0) < 1.001);
    CHECK(champagneTower(2, 1, 0) > 0.499 && champagneTower(2, 1, 0) < 0.501);
    CHECK(champagneTower(2, 1, 1) > 0.499 && champagneTower(2, 1, 1) < 0.501);
    CHECK(champagneTower(1, 1, 1) < 1e-9);
    CHECK(champagneTower(100, 3, 3) > 0.999 && champagneTower(100, 3, 3) < 1.001);
    puts("799. Champagne Tower: OK");
    return 0;
}