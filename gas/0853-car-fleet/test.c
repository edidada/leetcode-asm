#include "leetcode.h"
#include "test_util.h"

int carFleet(int target, int *position, int positionSize, int *speed, int speedSize);

int main(void)
{
    int p1[] = {10, 8, 0, 5, 3}, s1[] = {2, 4, 1, 1, 3};
    CHECK_EQ_INT(carFleet(12, p1, 5, s1, 5), 3);

    int p2[] = {3}, s2[] = {3};
    CHECK_EQ_INT(carFleet(10, p2, 1, s2, 1), 1);

    int p3[] = {0, 4, 2}, s3[] = {2, 1, 3};
    CHECK_EQ_INT(carFleet(10, p3, 3, s3, 3), 1);

    int p4[] = {0, 2, 4}, s4[] = {4, 2, 1};
    CHECK_EQ_INT(carFleet(10, p4, 3, s4, 3), 1);

    puts("853. Car Fleet: OK");
    return 0;
}