#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimizeArrayValue(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 7, 1, 6};
    CHECK_EQ_INT(minimizeArrayValue(a1, 4), 5);

    int a2[] = {10, 1};
    CHECK_EQ_INT(minimizeArrayValue(a2, 2), 10);

    int a3[] = {1};
    CHECK_EQ_INT(minimizeArrayValue(a3, 1), 1);

    int a4[] = {4, 4, 4, 4};
    CHECK_EQ_INT(minimizeArrayValue(a4, 4), 4);

    int a5[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(minimizeArrayValue(a5, 5), 3);

    puts("2439. Minimize Maximum of Array: OK");
    return 0;
}
