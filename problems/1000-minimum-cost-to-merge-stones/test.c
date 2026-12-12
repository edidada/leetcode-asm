#include "test_util.h"

int mergeStones(int *stones, int stonesSize, int k);

int main(void)
{
    int a[4] = {3, 2, 4, 1};
    CHECK_EQ_INT(mergeStones(a, 4, 2), 20);
    CHECK_EQ_INT(mergeStones(a, 4, 3), -1);
    int b[5] = {3, 5, 1, 2, 6};
    CHECK_EQ_INT(mergeStones(b, 5, 3), 25);
    int c[1] = {7};
    CHECK_EQ_INT(mergeStones(c, 1, 3), 0);
    CHECK_EQ_INT(mergeStones(c, 1, 1), 0);
    puts("1000. Minimum Cost to Merge Stones: OK");
    return 0;
}