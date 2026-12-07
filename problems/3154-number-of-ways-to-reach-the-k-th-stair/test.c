#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int waysToReachStair(int k);

int main(void)
{
    CHECK_EQ_INT(waysToReachStair(0), 2);
    CHECK_EQ_INT(waysToReachStair(1), 4);
    CHECK_EQ_INT(waysToReachStair(2), 3);

    puts("3154. Find Number of Ways to Reach the K-th Stair: OK");
    return 0;
}
