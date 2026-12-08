#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countValidSelections(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 0, 2, 0, 3};
    CHECK_EQ_INT(countValidSelections(a1, 5), 2);

    int a2[] = {2, 3, 4, 0, 4, 1, 0};
    CHECK_EQ_INT(countValidSelections(a2, 7), 0);

    int a3[] = {1, 0, 2};
    CHECK_EQ_INT(countValidSelections(a3, 3), 1);

    int a4[] = {0, 0, 0};
    CHECK_EQ_INT(countValidSelections(a4, 3), 6);

    int a5[] = {0};
    CHECK_EQ_INT(countValidSelections(a5, 1), 2);

    int a6[] = {1, 0};
    CHECK_EQ_INT(countValidSelections(a6, 2), 1);

    puts("3354. Make Array Elements Equal to Zero: OK");
    return 0;
}
