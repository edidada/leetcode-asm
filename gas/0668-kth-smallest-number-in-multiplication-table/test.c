#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(findKthNumberII(3, 3, 5), 3);
    CHECK_EQ_INT(findKthNumberII(2, 3, 6), 6);
    CHECK_EQ_INT(findKthNumberII(1, 1, 1), 1);
    CHECK_EQ_INT(findKthNumberII(3, 3, 1), 1);
    CHECK_EQ_INT(findKthNumberII(3, 3, 9), 9);
    CHECK_EQ_INT(findKthNumberII(4, 4, 5), 3);
    CHECK_EQ_INT(findKthNumberII(10, 10, 50), 24);
    puts("668. Kth Smallest Number in Multiplication Table: OK");
    return 0;
}
