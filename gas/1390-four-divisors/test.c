#include "test_util.h"

int sumFourDivisors(int *nums, int numsSize);

int main(void)
{
    int a[] = {21, 4, 7};
    CHECK_EQ_INT(sumFourDivisors(a, 3), 32);

    int b[] = {21, 21};
    CHECK_EQ_INT(sumFourDivisors(b, 2), 64);

    int c[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(sumFourDivisors(c, 5), 0);

    int d[] = {100000};
    CHECK_EQ_INT(sumFourDivisors(d, 1), 0);
    puts("1390. Four Divisors: OK");
    return 0;
}
