#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int commonFactors(int a, int b);

int main(void)
{
    CHECK_EQ_INT(commonFactors(12, 6), 4);
    CHECK_EQ_INT(commonFactors(25, 30), 2);
    CHECK_EQ_INT(commonFactors(1, 1), 1);
    CHECK_EQ_INT(commonFactors(7, 13), 1);
    CHECK_EQ_INT(commonFactors(1000, 1000), 16);
    CHECK_EQ_INT(commonFactors(6, 12), 4);
    CHECK_EQ_INT(commonFactors(2, 3), 1);

    puts("2427. Number of Common Factors: OK");
    return 0;
}
