#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minChanges(int n, int k);

int main(void)
{
    CHECK_EQ_INT(minChanges(13, 4), 2);
    CHECK_EQ_INT(minChanges(21, 21), 0);
    CHECK_EQ_INT(minChanges(14, 13), -1);
    CHECK_EQ_INT(minChanges(0, 0), 0);
    CHECK_EQ_INT(minChanges(0, 1), -1);

    puts("3226. Number of Bit Changes to Make Two Integers Equal: OK");
    return 0;
}
