#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int smallestValue(int n);

int main(void)
{
    CHECK_EQ_INT(smallestValue(15), 5);
    CHECK_EQ_INT(smallestValue(3), 3);
    CHECK_EQ_INT(smallestValue(4), 4);
    CHECK_EQ_INT(smallestValue(12), 7);
    CHECK_EQ_INT(smallestValue(9), 5);
    CHECK_EQ_INT(smallestValue(2), 2);
    CHECK_EQ_INT(smallestValue(8), 5);
    CHECK_EQ_INT(smallestValue(100), 5);

    puts("2507. Smallest Value After Replacing With Sum of Prime Factors: OK");
    return 0;
}
