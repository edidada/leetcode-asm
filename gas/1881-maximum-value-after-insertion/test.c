#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *maxValue(char *n, int x);

int main(void)
{
    CHECK_STR_EQ(maxValue("99", 9), "999");
    CHECK_STR_EQ(maxValue("-13", 2), "-123");
    CHECK_STR_EQ(maxValue("73", 6), "763");
    CHECK_STR_EQ(maxValue("1", 1), "11");
    CHECK_STR_EQ(maxValue("-1", 2), "-12");
    CHECK_STR_EQ(maxValue("123", 3), "3123");
    CHECK_STR_EQ(maxValue("-55", 5), "-555");
    CHECK_STR_EQ(maxValue("-132", 3), "-1323");

    puts("1881. Maximum Value after Insertion: OK");
    return 0;
}
