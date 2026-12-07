#include "test_util.h"

int getSum(int a, int b);

int main(void)
{
    CHECK_EQ_INT(getSum(1, 2), 3);
    CHECK_EQ_INT(getSum(-2, 3), 1);
    CHECK_EQ_INT(getSum(0, 0), 0);
    CHECK_EQ_INT(getSum(-1, -1), -2);

    puts("371. Sum of Two Integers: OK");
    return 0;
}
