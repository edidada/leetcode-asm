#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int sumOfMultiples(int n);

int main(void)
{
    CHECK_EQ_INT(sumOfMultiples(7), 21);
    CHECK_EQ_INT(sumOfMultiples(10), 40);
    CHECK_EQ_INT(sumOfMultiples(9), 30);
    CHECK_EQ_INT(sumOfMultiples(1), 0);
    CHECK_EQ_INT(sumOfMultiples(3), 3);
    CHECK_EQ_INT(sumOfMultiples(4), 3);
    CHECK_EQ_INT(sumOfMultiples(15), 81);

    puts("2652. Sum Multiples: OK");
    return 0;
}
