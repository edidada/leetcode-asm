#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumRecolors(char *blocks, int k);

int main(void)
{
    CHECK_EQ_INT(minimumRecolors("WBBWWBBWBW", 7), 3);
    CHECK_EQ_INT(minimumRecolors("WBWBBBW", 2), 0);
    CHECK_EQ_INT(minimumRecolors("BWWWBB", 6), 3);
    CHECK_EQ_INT(minimumRecolors("WWWW", 2), 2);
    CHECK_EQ_INT(minimumRecolors("BBBBB", 3), 0);
    CHECK_EQ_INT(minimumRecolors("W", 1), 1);
    CHECK_EQ_INT(minimumRecolors("B", 1), 0);

    puts("2379. Minimum Recolors to Get K Consecutive Black Blocks: OK");
    return 0;
}
