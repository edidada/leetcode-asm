#include "test_util.h"

int distinctAverages(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 100};
    CHECK_EQ_INT(distinctAverages(a1, 2), 1);

    int a2[] = {4, 1, 4, 0, 3, 5};
    CHECK_EQ_INT(distinctAverages(a2, 6), 2);

    int a3[] = {1, 2, 3, 4};
    CHECK_EQ_INT(distinctAverages(a3, 4), 2);

    puts("2465. Number of Distinct Averages: OK");
    return 0;
}
