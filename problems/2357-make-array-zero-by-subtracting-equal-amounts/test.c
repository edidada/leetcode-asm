#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumOperationsZero(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 5, 0, 3, 5};
    CHECK_EQ_INT(minimumOperationsZero(a1, 5), 3);

    int a2[] = {0};
    CHECK_EQ_INT(minimumOperationsZero(a2, 1), 0);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minimumOperationsZero(a3, 4), 1);

    int a4[] = {0, 0, 0};
    CHECK_EQ_INT(minimumOperationsZero(a4, 3), 0);

    int a5[] = {5, 4, 3, 2, 1};
    CHECK_EQ_INT(minimumOperationsZero(a5, 5), 5);

    int a6[] = {2, 2, 7, 7, 9};
    CHECK_EQ_INT(minimumOperationsZero(a6, 5), 3);

    puts("2357. Make Array Zero by Subtracting Equal Amounts: OK");
    return 0;
}
