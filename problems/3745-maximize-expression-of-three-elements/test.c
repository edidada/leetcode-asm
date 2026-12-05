#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximizeExpressionOfThree(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 4, 2, 5};
    CHECK_EQ_INT(maximizeExpressionOfThree(a1, 4), 8);

    int a2[] = {-2, 0, 5, -2, 4};
    CHECK_EQ_INT(maximizeExpressionOfThree(a2, 5), 11);

    int a3[] = {0, 0, 0};
    CHECK_EQ_INT(maximizeExpressionOfThree(a3, 3), 0);

    int a4[] = {-1, -2, -3};
    CHECK_EQ_INT(maximizeExpressionOfThree(a4, 3), 0);

    int a5[] = {5, 5, -5};
    CHECK_EQ_INT(maximizeExpressionOfThree(a5, 3), 15);

    puts("3745. Maximize Expression of Three Elements: OK");
    return 0;
}
