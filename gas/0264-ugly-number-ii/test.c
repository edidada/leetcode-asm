#include "test_util.h"

int nthUglyNumber(int n);

int main(void)
{
    CHECK_EQ_INT(nthUglyNumber(1), 1);
    CHECK_EQ_INT(nthUglyNumber(2), 2);
    CHECK_EQ_INT(nthUglyNumber(10), 12);
    CHECK_EQ_INT(nthUglyNumber(15), 24);
    CHECK_EQ_INT(nthUglyNumber(20), 36);

    puts("264. Ugly Number II: OK");
    return 0;
}
