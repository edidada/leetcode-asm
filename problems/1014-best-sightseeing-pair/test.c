#include "test_util.h"

int maxScoreSightseeingPair(int *values, int valuesSize);

int main(void)
{
    int a[5] = {8, 1, 5, 2, 6};
    CHECK_EQ_INT(maxScoreSightseeingPair(a, 5), 11);
    int b[2] = {1, 2};
    CHECK_EQ_INT(maxScoreSightseeingPair(b, 2), 2);
    int c[4] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxScoreSightseeingPair(c, 4), 6);
    puts("1014. Best Sightseeing Pair: OK");
    return 0;
}