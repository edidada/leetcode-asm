#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int differenceOfSums(int n, int m);

int main(void)
{
    CHECK_EQ_INT(differenceOfSums(10, 3), 19);
    CHECK_EQ_INT(differenceOfSums(5, 6), 15);
    CHECK_EQ_INT(differenceOfSums(5, 1), -15);
    CHECK_EQ_INT(differenceOfSums(10, 2), -5);
    CHECK_EQ_INT(differenceOfSums(1, 1), -1);
    CHECK_EQ_INT(differenceOfSums(1, 2), 1);

    puts("2894. Divisible and Non-divisible Sums Difference: OK");
    return 0;
}
