#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minArraySum(int *nums, int numsSize, int k, int op1, int op2);

int main(void)
{
    int a1[] = {2, 4, 3};
    CHECK_EQ_INT(minArraySum(a1, 3, 3, 2, 1), 3);

    int a2[] = {2, 4, 3};
    CHECK_EQ_INT(minArraySum(a2, 3, 3, 2, 0), 6);

    int a3[] = {4, 2, 1};
    CHECK_EQ_INT(minArraySum(a3, 3, 2, 1, 1), 3);

    int a4[] = {4, 2, 1};
    CHECK_EQ_INT(minArraySum(a4, 3, 2, 0, 0), 7);

    int a5[] = {7, 4, 3};
    CHECK_EQ_INT(minArraySum(a5, 3, 3, 1, 1), 8);

    int a6[] = {0, 0, 0};
    CHECK_EQ_INT(minArraySum(a6, 3, 5, 2, 2), 0);

    puts("3366. Minimum Array Sum: OK");
    return 0;
}
