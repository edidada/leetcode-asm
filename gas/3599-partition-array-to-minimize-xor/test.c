#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minXor(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(minXor(a1, 3), 0);

    int a2[] = {2, 3, 3, 2};
    CHECK_EQ_INT(minXor(a2, 4), 0);

    int a3[] = {1, 1, 2, 3, 1};
    CHECK_EQ_INT(minXor(a3, 5), 0);

    int a4[] = {1, 2, 4};
    CHECK_EQ_INT(minXor(a4, 3), 4);

    int a5[] = {7, 8};
    CHECK_EQ_INT(minXor(a5, 2), 8);

    int a6[] = {5, 5, 5};
    CHECK_EQ_INT(minXor(a6, 3), 5);

    puts("3599. Partition Array to Minimize XOR: OK");
    return 0;
}
