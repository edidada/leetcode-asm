#include "leetcode.h"
#include "test_util.h"

int nthSuperUglyNumber(int n, int *primes, int k);

int main(void)
{
    int p1[] = {2, 3, 5};
    CHECK_EQ_INT(nthSuperUglyNumber(1, p1, 3), 1);
    CHECK_EQ_INT(nthSuperUglyNumber(6, p1, 3), 6);

    int p2[] = {2, 7, 13, 19};
    CHECK_EQ_INT(nthSuperUglyNumber(12, p2, 4), 32);

    int p3[] = {2};
    CHECK_EQ_INT(nthSuperUglyNumber(10, p3, 1), 512);

    puts("313. Super Ugly Number: OK");
    return 0;
}
