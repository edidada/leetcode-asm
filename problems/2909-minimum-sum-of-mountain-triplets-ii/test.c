#include "test_util.h"

int minimumSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {8, 6, 1, 5, 3};
    CHECK_EQ_INT(minimumSum(a1, 5), 9);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(minimumSum(a2, 3), -1);

    int a3[] = {1, 3, 2};
    CHECK_EQ_INT(minimumSum(a3, 3), 6);

    int a4[] = {6, 5, 4, 3, 4, 5, 6};
    CHECK_EQ_INT(minimumSum(a4, 7), -1);

    int a5[] = {5, 4, 8, 7, 10, 2};
    CHECK_EQ_INT(minimumSum(a5, 6), 13);

    puts("2909. Minimum Sum of Mountain Triplets II: OK");
    return 0;
}
