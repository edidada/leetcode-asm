#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minMovesTarget(int target, int maxDoubles);

int main(void)
{
    CHECK_EQ_INT(minMovesTarget(5, 0), 4);
    CHECK_EQ_INT(minMovesTarget(19, 2), 7);
    CHECK_EQ_INT(minMovesTarget(10, 4), 4);
    CHECK_EQ_INT(minMovesTarget(1, 100), 0);
    CHECK_EQ_INT(minMovesTarget(3, 1), 2);
    CHECK_EQ_INT(minMovesTarget(1000000000, 0), 999999999);
    CHECK_EQ_INT(minMovesTarget(100, 1), 50);

    puts("2139. Minimum Moves to Reach Target Score: OK");
    return 0;
}
