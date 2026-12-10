#include "test_util.h"

int maxDistance(int *position, int positionSize, int m);

int main(void)
{
    int a[] = {1, 2, 3, 4, 7};
    CHECK_EQ_INT(maxDistance(a, 5, 3), 3);
    int b[] = {5, 4, 3, 2, 1, 1000000000};
    CHECK_EQ_INT(maxDistance(b, 6, 2), 999999999);
    int c[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maxDistance(c, 5, 5), 1);
    int d[] = {1, 2};
    CHECK_EQ_INT(maxDistance(d, 2, 2), 1);
    int e[] = {79, 74, 57, 22};
    CHECK_EQ_INT(maxDistance(e, 4, 4), 5);
    puts("1552. Magnetic Force Between Two Balls: OK");
    return 0;
}
