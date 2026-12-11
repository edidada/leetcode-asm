#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int sumOfSquares(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    CHECK_EQ_INT(sumOfSquares(a1, 4), 21);

    int a2[] = {2, 7, 1, 19, 18, 3};
    CHECK_EQ_INT(sumOfSquares(a2, 6), 63);

    int a3[] = {5};
    CHECK_EQ_INT(sumOfSquares(a3, 1), 25);

    int a4[] = {2, 3};
    CHECK_EQ_INT(sumOfSquares(a4, 2), 13);

    int a5[] = {1, 1, 1, 1, 1, 1};
    CHECK_EQ_INT(sumOfSquares(a5, 6), 4);

    int a6[] = {1, 1, 1};
    CHECK_EQ_INT(sumOfSquares(a6, 3), 2);

    puts("2778. Sum of Squares of Special Elements: OK");
    return 0;
}
