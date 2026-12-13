#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_STR_EQ(originalDigits("owoztneoer"), "012");
    CHECK_STR_EQ(originalDigits("fviefuro"), "45");
    CHECK_STR_EQ(originalDigits("zero"), "0");
    CHECK_STR_EQ(originalDigits("nnei"), "9");
    CHECK_STR_EQ(originalDigits("seveneightnine"), "789");

    puts("423. Reconstruct Original Digits from English: OK");
    return 0;
}