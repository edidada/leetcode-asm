#include "test_util.h"

int countTriplets(int *nums, int numsSize);

int main(void)
{
    int a[3] = {2, 1, 3};
    CHECK_EQ_INT(countTriplets(a, 3), 12);
    int b[1] = {1};
    CHECK_EQ_INT(countTriplets(b, 1), 0);
    int c[4] = {1, 1, 1, 1};
    CHECK_EQ_INT(countTriplets(c, 4), 0);
    int d[2] = {0, 0};
    CHECK_EQ_INT(countTriplets(d, 2), 8);
    int e[4] = {2, 1, 3, 0};
    CHECK_EQ_INT(countTriplets(e, 4), 49);
    puts("982. Triples with Bitwise AND Equal To Zero: OK");
    return 0;
}