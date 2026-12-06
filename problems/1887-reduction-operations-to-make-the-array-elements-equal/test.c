#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int reductionOperations(int *nums, int numsSize);

int main(void)
{
    int a1[] = {5, 1, 3};
    CHECK_EQ_INT(reductionOperations(a1, 3), 3);

    int a2[] = {1, 1, 1};
    CHECK_EQ_INT(reductionOperations(a2, 3), 0);

    int a3[] = {1, 1, 2, 2, 3};
    CHECK_EQ_INT(reductionOperations(a3, 5), 4);

    int a4[] = {4, 3, 2, 1};
    CHECK_EQ_INT(reductionOperations(a4, 4), 6);

    int a5[] = {1, 2};
    CHECK_EQ_INT(reductionOperations(a5, 2), 1);

    puts("1887. Reduction Operations to Make the Array Elements Equal: OK");
    return 0;
}
