#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_STR_EQ(toHex(26), "1a");
    CHECK_STR_EQ(toHex(-1), "ffffffff");
    CHECK_STR_EQ(toHex(0), "0");
    CHECK_STR_EQ(toHex(16), "10");
    CHECK_STR_EQ(toHex(-2), "fffffffe");
    CHECK_STR_EQ(toHex(3054), "bee");

    puts("405. Convert a Number to Hexadecimal: OK");
    return 0;
}
