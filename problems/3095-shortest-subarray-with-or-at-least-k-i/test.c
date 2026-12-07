#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumSubarrayLength(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(minimumSubarrayLength(a1, 3, 2), 1);

    int a2[] = {2, 1, 8};
    CHECK_EQ_INT(minimumSubarrayLength(a2, 3, 10), 3);

    int a3[] = {1, 2};
    CHECK_EQ_INT(minimumSubarrayLength(a3, 2, 0), 1);

    int a4[] = {1, 2};
    CHECK_EQ_INT(minimumSubarrayLength(a4, 2, 8), -1);

    int a5[] = {1, 2, 4};
    CHECK_EQ_INT(minimumSubarrayLength(a5, 3, 7), 3);

    puts("3095. Shortest Subarray With OR at Least K I: OK");
    return 0;
}
