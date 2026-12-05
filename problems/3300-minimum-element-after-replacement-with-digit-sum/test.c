#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minElement(int *nums, int numsSize);

int main(void)
{
    int a1[] = {10, 12, 13, 14};
    CHECK_EQ_INT(minElement(a1, 4), 1);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minElement(a2, 4), 1);

    int a3[] = {999, 19, 199};
    CHECK_EQ_INT(minElement(a3, 3), 10);

    int a4[] = {1000};
    CHECK_EQ_INT(minElement(a4, 1), 1);

    int a5[] = {9999, 8888};
    CHECK_EQ_INT(minElement(a5, 2), 32);

    puts("3300. Minimum Element After Replacement With Digit Sum: OK");
    return 0;
}
