#include "test_util.h"

int flipgame(int *fronts, int *backs, int frontsSize);

int main(void)
{
    int f1[] = {1, 2, 4, 4, 7};
    int b1[] = {1, 3, 4, 1, 3};
    CHECK_EQ_INT(flipgame(f1, b1, 5), 2);
    int f2[] = {1};
    int b2[] = {1};
    CHECK_EQ_INT(flipgame(f2, b2, 1), 0);
    int f3[] = {1, 1};
    int b3[] = {1, 1};
    CHECK_EQ_INT(flipgame(f3, b3, 2), 0);
    int f4[] = {2, 3};
    int b4[] = {3, 2};
    CHECK_EQ_INT(flipgame(f4, b4, 2), 2);
    puts("822. Card Flipping Game: OK");
    return 0;
}