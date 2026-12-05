#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *generateTheString(int n);

int main(void)
{
    CHECK_STR_EQ(generateTheString(1), "a");
    CHECK_STR_EQ(generateTheString(2), "ab");
    CHECK_STR_EQ(generateTheString(3), "aaa");
    CHECK_STR_EQ(generateTheString(4), "aaab");
    CHECK_STR_EQ(generateTheString(5), "aaaaa");
    CHECK_STR_EQ(generateTheString(7), "aaaaaaa");
    CHECK_STR_EQ(generateTheString(10), "aaaaaaaaab");

    puts("1374. Generate a String With Characters That Have Odd Counts: OK");
    return 0;
}
