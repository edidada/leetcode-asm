#include "test_util.h"

int minimumOperations(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 1, 3, 2, 1};
    CHECK_EQ_INT(minimumOperations(a1, 5), 3);

    int a2[] = {1, 3, 2, 1, 3, 3};
    CHECK_EQ_INT(minimumOperations(a2, 6), 2);

    int a3[] = {2, 2, 2, 2, 3, 3};
    CHECK_EQ_INT(minimumOperations(a3, 6), 0);

    puts("2826. Sorting Three Groups: OK");
    return 0;
}
