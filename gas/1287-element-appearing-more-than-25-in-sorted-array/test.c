#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findSpecialInteger(int *arr, int arrSize);

int main(void)
{
    int a1[] = {1, 2, 2, 6, 6, 6, 6, 7, 10};
    CHECK_EQ_INT(findSpecialInteger(a1, 9), 6);

    int a2[] = {1, 1};
    CHECK_EQ_INT(findSpecialInteger(a2, 2), 1);

    int a3[] = {1, 2, 3, 3};
    CHECK_EQ_INT(findSpecialInteger(a3, 4), 3);

    int a4[] = {1, 1, 2, 2, 3};
    CHECK_EQ_INT(findSpecialInteger(a4, 5), 1);

    int a5[] = {1};
    CHECK_EQ_INT(findSpecialInteger(a5, 1), 1);

    int a6[] = {1, 1, 1, 2};
    CHECK_EQ_INT(findSpecialInteger(a6, 4), 1);

    puts("1287. Element Appearing More Than 25% In Sorted Array: OK");
    return 0;
}
