#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long waysToBuyPensPencils(int total, int cost1, int cost2);

int main(void)
{
    CHECK_EQ_INT(waysToBuyPensPencils(20, 10, 5), 9);
    CHECK_EQ_INT(waysToBuyPensPencils(5, 10, 10), 1);
    CHECK_EQ_INT(waysToBuyPensPencils(1, 1, 1), 3);
    CHECK_EQ_INT(waysToBuyPensPencils(20, 5, 10), 9);
    CHECK_EQ_INT(waysToBuyPensPencils(1000000, 1, 1), 500001500001LL);

    puts("2240. Number of Ways to Buy Pens and Pencils: OK");
    return 0;
}
