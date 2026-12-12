#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int sumOfGoodNumbers(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 3, 2, 5, 7, 0};
    CHECK_EQ_INT(sumOfGoodNumbers(a1, 6, 2), 12);

    int a2[] = {2, 1};
    CHECK_EQ_INT(sumOfGoodNumbers(a2, 2, 1), 2);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(sumOfGoodNumbers(a3, 3, 1), 3);

    int a4[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(sumOfGoodNumbers(a4, 5, 2), 9);

    puts("3452. Sum of Good Numbers: OK");
    return 0;
}
