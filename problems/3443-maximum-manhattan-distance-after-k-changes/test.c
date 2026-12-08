#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxDistance(char *s, int k);

int main(void)
{
    CHECK_EQ_INT(maxDistance("NWSE", 1), 3);
    CHECK_EQ_INT(maxDistance("NSWWEW", 3), 6);
    CHECK_EQ_INT(maxDistance("EW", 0), 1);
    CHECK_EQ_INT(maxDistance("N", 0), 1);
    CHECK_EQ_INT(maxDistance("NN", 0), 2);
    CHECK_EQ_INT(maxDistance("NS", 0), 1);
    CHECK_EQ_INT(maxDistance("SS", 1), 2);

    puts("3443. Maximum Manhattan Distance After K Changes: OK");
    return 0;
}
