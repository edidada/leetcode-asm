#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int smallestNumberAllSet(int n);

int main(void)
{
    CHECK_EQ_INT(smallestNumberAllSet(5), 7);
    CHECK_EQ_INT(smallestNumberAllSet(1), 1);
    CHECK_EQ_INT(smallestNumberAllSet(10), 15);
    CHECK_EQ_INT(smallestNumberAllSet(7), 7);
    CHECK_EQ_INT(smallestNumberAllSet(8), 15);
    CHECK_EQ_INT(smallestNumberAllSet(100), 127);

    puts("3370. Smallest Number With All Set Bits: OK");
    return 0;
}
