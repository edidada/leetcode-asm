#include "test_util.h"

int stoneGameVII(int *stones, int stonesSize);

int main(void)
{
    int a[] = {5, 3, 1, 4, 2};
    CHECK_EQ_INT(stoneGameVII(a, 5), 6);

    int b[] = {7, 90, 5, 1, 100, 10, 10, 2};
    CHECK_EQ_INT(stoneGameVII(b, 8), 122);

    int c[] = {1, 2};
    CHECK_EQ_INT(stoneGameVII(c, 2), 2);

    int d[] = {7};
    CHECK_EQ_INT(stoneGameVII(d, 1), 0);

    puts("1690. Stone Game VII: OK");
    return 0;
}
