#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    CHECK_EQ_INT(maximumSwap(2736), 7236);
    CHECK_EQ_INT(maximumSwap(9973), 9973);
    CHECK_EQ_INT(maximumSwap(98368), 98863);
    CHECK_EQ_INT(maximumSwap(1993), 9913);
    CHECK_EQ_INT(maximumSwap(1), 1);
    puts("670. Maximum Swap: OK");
    return 0;
}