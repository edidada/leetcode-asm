#include "test_util.h"

int checkArray(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {2, 2, 3, 3, 2, 2};
    CHECK_EQ_INT(checkArray(a1, 6, 3), 0);

    int a2[] = {1, 3, 1, 1};
    CHECK_EQ_INT(checkArray(a2, 4, 2), 0);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(checkArray(a3, 4, 2), 1);

    int a4[] = {0, 0, 0};
    CHECK_EQ_INT(checkArray(a4, 3, 2), 1);

    puts("2772. Apply Operations to Make All Array Elements Equal to Zero: OK");
    return 0;
}
