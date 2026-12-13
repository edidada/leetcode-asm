#include "leetcode.h"
#include "test_util.h"

char *convertToBase7(int num);

int main(void)
{
    CHECK_STR_EQ(convertToBase7(100), "202");
    CHECK_STR_EQ(convertToBase7(-7), "-10");
    CHECK_STR_EQ(convertToBase7(0), "0");
    CHECK_STR_EQ(convertToBase7(7), "10");
    CHECK_STR_EQ(convertToBase7(-10000000), "-150666343");

    puts("504. Base 7: OK");
    return 0;
}
