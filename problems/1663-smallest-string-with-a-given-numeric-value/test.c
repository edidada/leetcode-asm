#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *getSmallestString(int n, int k);

int main(void)
{
    CHECK_STR_EQ(getSmallestString(3, 27), "aay");
    CHECK_STR_EQ(getSmallestString(5, 73), "aaszz");
    CHECK_STR_EQ(getSmallestString(1, 1), "a");
    CHECK_STR_EQ(getSmallestString(1, 26), "z");
    CHECK_STR_EQ(getSmallestString(2, 52), "zz");
    CHECK_STR_EQ(getSmallestString(4, 52), "aaxz");

    puts("1663. Smallest String With A Given Numeric Value: OK");
    return 0;
}
