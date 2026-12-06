#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minimumPerimeter(long long neededApples);

int main(void)
{
    CHECK_EQ_INT(minimumPerimeter(1), 8);
    CHECK_EQ_INT(minimumPerimeter(12), 8);
    CHECK_EQ_INT(minimumPerimeter(13), 16);
    CHECK_EQ_INT(minimumPerimeter(1000000000LL), 5040);
    CHECK_EQ_INT(minimumPerimeter(1000000000000000LL), 503968);

    puts("1954. Minimum Garden Perimeter to Collect Enough Apples: OK");
    return 0;
}
