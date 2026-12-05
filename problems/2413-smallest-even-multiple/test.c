#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int smallestEvenMultiple(int n);

int main(void)
{
    CHECK_EQ_INT(smallestEvenMultiple(5), 10);
    CHECK_EQ_INT(smallestEvenMultiple(6), 6);
    CHECK_EQ_INT(smallestEvenMultiple(1), 2);
    CHECK_EQ_INT(smallestEvenMultiple(2), 2);
    CHECK_EQ_INT(smallestEvenMultiple(3), 6);
    CHECK_EQ_INT(smallestEvenMultiple(150), 150);
    CHECK_EQ_INT(smallestEvenMultiple(149), 298);

    puts("2413. Smallest Even Multiple: OK");
    return 0;
}
