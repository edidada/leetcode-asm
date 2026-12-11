#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isFascinating(int n);

int main(void)
{
    CHECK(isFascinating(192));
    CHECK(isFascinating(219));
    CHECK(!isFascinating(100));
    CHECK(!isFascinating(999));
    CHECK(!isFascinating(123));
    CHECK(!isFascinating(267));
    CHECK(isFascinating(327));
    CHECK(!isFascinating(500));
    CHECK(!isFascinating(111));

    puts("2729. Check if The Number is Fascinating: OK");
    return 0;
}
