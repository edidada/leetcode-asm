#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int theMaximumAchievableX(int num, int t);

int main(void)
{
    CHECK_EQ_INT(theMaximumAchievableX(4, 1), 6);
    CHECK_EQ_INT(theMaximumAchievableX(3, 2), 7);
    CHECK_EQ_INT(theMaximumAchievableX(0, 0), 0);
    CHECK_EQ_INT(theMaximumAchievableX(10, 0), 10);
    CHECK_EQ_INT(theMaximumAchievableX(1, 100), 201);
    CHECK_EQ_INT(theMaximumAchievableX(50, 25), 100);
    CHECK_EQ_INT(theMaximumAchievableX(-5, 3), 1);

    puts("2769. Find the Maximum Achievable Number: OK");
    return 0;
}
