#include "test_util.h"

int numRollsToTarget(int n, int k, int target);

int main(void)
{
    CHECK_EQ_INT(numRollsToTarget(1, 6, 3), 1);
    CHECK_EQ_INT(numRollsToTarget(2, 6, 7), 6);
    CHECK_EQ_INT(numRollsToTarget(30, 30, 500), 222616187);
    CHECK_EQ_INT(numRollsToTarget(2, 5, 10), 1);
    CHECK_EQ_INT(numRollsToTarget(2, 5, 11), 0);
    puts("1155. Number of Dice Rolls With Target Sum: OK");
    return 0;
}