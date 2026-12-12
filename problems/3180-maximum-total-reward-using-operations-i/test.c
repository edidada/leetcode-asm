#include "test_util.h"

int maxTotalReward(int *rewardValues, int rewardValuesSize);

int main(void)
{
    int a1[] = {1, 1, 3, 3};
    CHECK_EQ_INT(maxTotalReward(a1, 4), 4);

    int a2[] = {1, 1, 3, 3, 5};
    CHECK_EQ_INT(maxTotalReward(a2, 5), 9);

    int a3[] = {1};
    CHECK_EQ_INT(maxTotalReward(a3, 1), 1);

    int a4[] = {7, 7};
    CHECK_EQ_INT(maxTotalReward(a4, 2), 7);

    puts("3180. Maximum Total Reward Using Operations I: OK");
    return 0;
}
