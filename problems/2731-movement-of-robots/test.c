#include "test_util.h"

int sumDistance(int *nums, int numsSize, char *s, int d);

int main(void)
{
    int a1[] = {-2, 0, 2};
    CHECK_EQ_INT(sumDistance(a1, 3, "RLL", 3), 8);

    int a2[] = {1, 0};
    CHECK_EQ_INT(sumDistance(a2, 2, "RL", 2), 5);

    int a3[] = {0};
    CHECK_EQ_INT(sumDistance(a3, 1, "R", 5), 0);

    puts("2731. Movement of Robots: OK");
    return 0;
}
