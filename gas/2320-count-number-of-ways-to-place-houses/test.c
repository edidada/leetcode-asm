#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countHousePlacements(int n);

int main(void)
{
    CHECK_EQ_INT(countHousePlacements(1), 4);
    CHECK_EQ_INT(countHousePlacements(2), 9);
    CHECK_EQ_INT(countHousePlacements(3), 25);
    CHECK_EQ_INT(countHousePlacements(4), 64);
    CHECK_EQ_INT(countHousePlacements(5), 169);

    puts("2320. Count Number of Ways to Place Houses: OK");
    return 0;
}
