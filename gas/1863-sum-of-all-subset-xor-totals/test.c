#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int subsetXORSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3};
    CHECK_EQ_INT(subsetXORSum(a1, 2), 6);

    int a2[] = {5, 1, 6};
    CHECK_EQ_INT(subsetXORSum(a2, 3), 28);

    int a3[] = {1};
    CHECK_EQ_INT(subsetXORSum(a3, 1), 1);

    int a4[] = {1, 1, 1};
    CHECK_EQ_INT(subsetXORSum(a4, 3), 4);

    puts("1863. Sum of All Subset XOR Totals: OK");
    return 0;
}
