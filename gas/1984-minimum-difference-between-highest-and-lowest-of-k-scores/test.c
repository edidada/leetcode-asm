#include "test_util.h"

int minimumDifference(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {90};
    CHECK_EQ_INT(minimumDifference(a1, 1, 1), 0);

    int a2[] = {9, 4, 1, 7};
    CHECK_EQ_INT(minimumDifference(a2, 4, 2), 2);

    int a3[] = {9, 4, 1, 7};
    CHECK_EQ_INT(minimumDifference(a3, 4, 3), 5);

    puts("1984. Minimum Difference Between Highest and Lowest of K Scores: OK");
    return 0;
}
