#include "test_util.h"

int nthUglyNumber(int n, int a, int b, int c);

int main(void)
{
    CHECK_EQ_INT(nthUglyNumber(3, 2, 3, 5), 4);
    CHECK_EQ_INT(nthUglyNumber(4, 2, 3, 4), 6);
    CHECK_EQ_INT(nthUglyNumber(5, 2, 11, 13), 10);
    CHECK_EQ_INT(nthUglyNumber(1, 2, 3, 5), 2);
    CHECK_EQ_INT(nthUglyNumber(10, 7, 7, 7), 70);
    CHECK_EQ_INT(nthUglyNumber(1000000000, 2, 217983653, 336916467), 1999999984);
    puts("1201. Ugly Number III: OK");
    return 0;
}