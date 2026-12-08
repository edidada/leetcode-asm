#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countWinningSequences(char *s);

int main(void)
{
    CHECK_EQ_INT(countWinningSequences("F"), 1);
    CHECK_EQ_INT(countWinningSequences("W"), 1);
    CHECK_EQ_INT(countWinningSequences("E"), 1);
    CHECK_EQ_INT(countWinningSequences("FFF"), 3);
    CHECK_EQ_INT(countWinningSequences("FWEFW"), 18);
    CHECK_EQ_INT(countWinningSequences("FF"), 2);
    CHECK_EQ_INT(countWinningSequences("EE"), 2);

    puts("3320. Count The Number of Winning Sequences: OK");
    return 0;
}
