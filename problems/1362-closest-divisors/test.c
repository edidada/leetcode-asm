#include "test_util.h"

int *closestDivisors(int num, int *returnSize);

static void chk(int num, int a, int b)
{
    int rs = 0;
    int *r = closestDivisors(num, &rs);
    CHECK_EQ_INT(rs, 2);
    long long p = (long long)r[0] * r[1];
    CHECK(p == num + 1 || p == num + 2);
    long long d1 = (long long)a - b, d2 = (long long)r[0] - r[1];
    if (d1 < 0)
        d1 = -d1;
    if (d2 < 0)
        d2 = -d2;
    CHECK_EQ_INT((int)d2, (int)d1);
}

int main(void)
{
    chk(8, 3, 3);
    chk(123, 5, 25);
    chk(999, 25, 40);
    chk(1, 1, 2);
    chk(2, 2, 2);
    puts("1362. Closest Divisors: OK");
    return 0;
}