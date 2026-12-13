#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(minSteps(1), 0);
    CHECK_EQ_INT(minSteps(2), 2);
    CHECK_EQ_INT(minSteps(3), 3);
    CHECK_EQ_INT(minSteps(4), 4);
    CHECK_EQ_INT(minSteps(5), 5);
    CHECK_EQ_INT(minSteps(9), 6);
    CHECK_EQ_INT(minSteps(12), 7);
    CHECK_EQ_INT(minSteps(1000), 21);

    puts("650. 2 Keys Keyboard: OK");
    return 0;
}