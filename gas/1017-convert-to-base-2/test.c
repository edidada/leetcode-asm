#include "test_util.h"

char *baseNeg2(int n);

int main(void)
{
    CHECK_STR_EQ(baseNeg2(0), "0");
    CHECK_STR_EQ(baseNeg2(1), "1");
    CHECK_STR_EQ(baseNeg2(2), "110");
    CHECK_STR_EQ(baseNeg2(3), "111");
    CHECK_STR_EQ(baseNeg2(4), "100");
    puts("1017. Convert to Base -2: OK");
    return 0;
}