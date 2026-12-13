#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_STR_EQ(fractionAddition("-1/2+1/2"), "0/1");
    CHECK_STR_EQ(fractionAddition("-1/2+1/2+1/3"), "1/3");
    CHECK_STR_EQ(fractionAddition("1/3-1/2"), "-1/6");
    CHECK_STR_EQ(fractionAddition("5/3+1/3"), "2");
    CHECK_STR_EQ(fractionAddition("1/2+1/2+1/3"), "4/3");
    puts("592. Fraction Addition and Subtraction: OK");
    return 0;
}