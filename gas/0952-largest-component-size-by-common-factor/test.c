#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int a1[] = {4, 6, 15, 35};
    CHECK_EQ_INT(largestComponentSize(a1, 4), 4);

    int a2[] = {20, 50, 9, 63};
    CHECK_EQ_INT(largestComponentSize(a2, 4), 2);

    int a3[] = {2, 3, 6, 7, 4, 12, 21, 39};
    CHECK_EQ_INT(largestComponentSize(a3, 8), 8);

    int a4[] = {1, 2, 3, 5};
    CHECK_EQ_INT(largestComponentSize(a4, 4), 1);
    puts("952. Largest Component Size by Common Factor: OK");
    return 0;
}