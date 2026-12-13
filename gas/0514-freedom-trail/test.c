#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    CHECK_EQ_INT(findRotateSteps("godding", "gd"), 4);
    CHECK_EQ_INT(findRotateSteps("abcde", "ade"), 6);
    CHECK_EQ_INT(findRotateSteps("godding", "godding"), 13);
    puts("514. Freedom Trail: OK");
    return 0;
}