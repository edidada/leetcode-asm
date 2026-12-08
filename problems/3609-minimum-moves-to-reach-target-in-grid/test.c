#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minMoves(int sx, int sy, int tx, int ty);

int main(void)
{
    CHECK_EQ_INT(minMoves(1, 2, 5, 4), 2);
    CHECK_EQ_INT(minMoves(0, 1, 2, 3), 3);
    CHECK_EQ_INT(minMoves(1, 1, 2, 2), -1);
    CHECK_EQ_INT(minMoves(5, 5, 5, 5), 0);
    CHECK_EQ_INT(minMoves(1, 1, 2, 1), 1);
    CHECK_EQ_INT(minMoves(0, 0, 0, 0), 0);
    CHECK_EQ_INT(minMoves(0, 0, 2, 2), -1);
    CHECK_EQ_INT(minMoves(1, 2, 1, 2), 0);

    puts("3609. Minimum Moves to Reach Target in Grid: OK");
    return 0;
}
