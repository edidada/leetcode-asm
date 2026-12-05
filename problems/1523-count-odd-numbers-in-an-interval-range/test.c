#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countOdds(int low, int high);

int main(void)
{
    CHECK_EQ_INT(countOdds(3, 7), 3);
    CHECK_EQ_INT(countOdds(8, 10), 1);
    CHECK_EQ_INT(countOdds(0, 0), 0);
    CHECK_EQ_INT(countOdds(1, 1), 1);
    CHECK_EQ_INT(countOdds(0, 1), 1);
    CHECK_EQ_INT(countOdds(7, 10), 2);
    CHECK_EQ_INT(countOdds(2, 2), 0);

    puts("1523. Count Odd Numbers in an Interval Range: OK");
    return 0;
}
