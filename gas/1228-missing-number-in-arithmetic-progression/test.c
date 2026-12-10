#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int missingNumber(int *arr, int arrSize);

int main(void)
{
    int a1[] = {5, 7, 11, 13};
    CHECK_EQ_INT(missingNumber(a1, 4), 9);

    int a2[] = {15, 13, 12};
    CHECK_EQ_INT(missingNumber(a2, 3), 14);

    int a3[] = {1, 2, 4};
    CHECK_EQ_INT(missingNumber(a3, 3), 3);

    int a4[] = {10, 5, 20, 25, 30};
    CHECK_EQ_INT(missingNumber(a4, 5), 15);

    int a5[] = {1, 3, 5, 9, 11};
    CHECK_EQ_INT(missingNumber(a5, 5), 7);

    int a6[] = {0, 1, 2, 4};
    CHECK_EQ_INT(missingNumber(a6, 4), 3);

    puts("1228. Missing Number In Arithmetic Progression: OK");
    return 0;
}
