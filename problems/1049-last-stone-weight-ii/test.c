#include "test_util.h"

int lastStoneWeightII(int *stones, int stonesSize);

int main(void)
{
    int a[6] = {2, 7, 4, 1, 8, 1};
    CHECK_EQ_INT(lastStoneWeightII(a, 6), 1);
    int b[6] = {31, 26, 33, 21, 40};
    CHECK_EQ_INT(lastStoneWeightII(b, 5), 5);
    int c[1] = {7};
    CHECK_EQ_INT(lastStoneWeightII(c, 1), 7);
    int d[2] = {5, 5};
    CHECK_EQ_INT(lastStoneWeightII(d, 2), 0);
    puts("1049. Last Stone Weight II: OK");
    return 0;
}