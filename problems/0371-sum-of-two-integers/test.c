#include "test_util.h"

int getSum(int a, int b);

int main(void)
{
    CHECK_EQ_INT(getSum(1, 2), 3);
    CHECK_EQ_INT(getSum(2, 3), 5);
    CHECK_EQ_INT(getSum(-1, 1), 0);
    CHECK_EQ_INT(getSum(-5, -7), -12);
    CHECK_EQ_INT(getSum(1000, -1), 999);
    puts("371. Sum of Two Integers: OK");
    return 0;
}