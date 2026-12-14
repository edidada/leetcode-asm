#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(kInversePairs(3, 0), 1);
    CHECK_EQ_INT(kInversePairs(3, 1), 2);
    CHECK_EQ_INT(kInversePairs(3, 2), 2);
    CHECK_EQ_INT(kInversePairs(3, 3), 1);
    CHECK_EQ_INT(kInversePairs(1, 0), 1);
    CHECK_EQ_INT(kInversePairs(2, 1), 1);
    CHECK_EQ_INT(kInversePairs(2, 0), 1);
    puts("629. K Inverse Pairs Array: OK");
    return 0;
}
