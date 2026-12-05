#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int evenNumberBitwiseORs(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    CHECK_EQ_INT(evenNumberBitwiseORs(a1, 4), 6);

    int a2[] = {2, 4, 6};
    CHECK_EQ_INT(evenNumberBitwiseORs(a2, 3), 6);

    int a3[] = {1, 3, 5};
    CHECK_EQ_INT(evenNumberBitwiseORs(a3, 3), 0);

    int a4[] = {8, 2, 10, 7};
    CHECK_EQ_INT(evenNumberBitwiseORs(a4, 4), 10);

    int a5[] = {12};
    CHECK_EQ_INT(evenNumberBitwiseORs(a5, 1), 12);

    puts("3688. Bitwise OR of Even Numbers in an Array: OK");
    return 0;
}
