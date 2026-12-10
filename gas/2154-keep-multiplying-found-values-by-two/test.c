#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findFinalValue(int *nums, int numsSize, int original);

int main(void)
{
    int a1[] = {5, 3, 6, 1, 12};
    CHECK_EQ_INT(findFinalValue(a1, 5, 3), 24);

    int a2[] = {2, 7, 9};
    CHECK_EQ_INT(findFinalValue(a2, 3, 4), 4);

    int a3[] = {2, 7, 9};
    CHECK_EQ_INT(findFinalValue(a3, 3, 2), 4);

    int a4[] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10};
    CHECK_EQ_INT(findFinalValue(a4, 10, 1), 16);

    int a5[] = {1000};
    CHECK_EQ_INT(findFinalValue(a5, 1, 1000), 2000);

    int a6[] = {8, 4, 2};
    CHECK_EQ_INT(findFinalValue(a6, 3, 2), 16);

    puts("2154. Keep Multiplying Found Values by Two: OK");
    return 0;
}
