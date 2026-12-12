#include "test_util.h"

char *countAndSay(int n);

int main(void)
{
    CHECK_STR_EQ(countAndSay(1), "1");
    CHECK_STR_EQ(countAndSay(2), "11");
    CHECK_STR_EQ(countAndSay(3), "21");
    CHECK_STR_EQ(countAndSay(4), "1211");
    CHECK_STR_EQ(countAndSay(5), "111221");
    CHECK_STR_EQ(countAndSay(6), "312211");
    CHECK_STR_EQ(countAndSay(10), "13211311123113112211");

    CHECK_EQ_INT((int)strlen(countAndSay(30)), 4462);

    puts("38. Count and Say: OK");
    return 0;
}
