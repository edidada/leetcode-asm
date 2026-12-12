#include "test_util.h"

long long maximumHappinessSum(int *happiness, int happinessSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(maximumHappinessSum(a1, 3, 2), 4);

    int a2[] = {2, 3, 4, 5};
    CHECK_EQ_INT(maximumHappinessSum(a2, 4, 1), 5);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maximumHappinessSum(a3, 4, 2), 1);

    int a4[] = {12, 5, 8};
    CHECK_EQ_INT(maximumHappinessSum(a4, 3, 3), 22);

    puts("3075. Maximize Happiness of Selected Children: OK");
    return 0;
}
