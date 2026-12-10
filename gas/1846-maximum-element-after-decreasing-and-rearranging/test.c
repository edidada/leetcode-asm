#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumElementAfterDecrementingAndRearranging(int *arr, int arrSize);

int main(void)
{
    int a1[] = {2, 2, 1, 2, 1};
    CHECK_EQ_INT(maximumElementAfterDecrementingAndRearranging(a1, 5), 2);

    int a2[] = {100, 1, 1000};
    CHECK_EQ_INT(maximumElementAfterDecrementingAndRearranging(a2, 3), 3);

    int a3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maximumElementAfterDecrementingAndRearranging(a3, 5), 5);

    int a4[] = {1, 1, 1};
    CHECK_EQ_INT(maximumElementAfterDecrementingAndRearranging(a4, 3), 1);

    int a5[] = {3};
    CHECK_EQ_INT(maximumElementAfterDecrementingAndRearranging(a5, 1), 1);

    puts("1846. Maximum Element After Decreasing and Rearranging: OK");
    return 0;
}
