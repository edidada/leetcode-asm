#include <stdbool.h>
#include "test_util.h"

bool reorderedPowerOf2(int n);

int main(void)
{
    CHECK_EQ_INT(reorderedPowerOf2(1), 1);
    CHECK_EQ_INT(reorderedPowerOf2(10), 0);
    CHECK_EQ_INT(reorderedPowerOf2(16), 1);
    CHECK_EQ_INT(reorderedPowerOf2(24), 0);
    CHECK_EQ_INT(reorderedPowerOf2(46), 1);
    puts("869. Reordered Power of 2: OK");
    return 0;
}