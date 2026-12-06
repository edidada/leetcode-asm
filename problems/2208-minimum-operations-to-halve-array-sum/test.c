#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int halveArray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {5, 19, 8, 1};
    CHECK_EQ_INT(halveArray(a1, 4), 3);

    int a2[] = {3, 8, 20};
    CHECK_EQ_INT(halveArray(a2, 3), 3);

    int a3[] = {1};
    CHECK_EQ_INT(halveArray(a3, 1), 1);

    int a4[] = {1, 1};
    CHECK_EQ_INT(halveArray(a4, 2), 2);

    int a5[] = {10000000, 10000000};
    CHECK_EQ_INT(halveArray(a5, 2), 2);

    int a6[] = {1, 2};
    CHECK_EQ_INT(halveArray(a6, 2), 2);

    puts("2208. Minimum Operations to Halve Array Sum: OK");
    return 0;
}
