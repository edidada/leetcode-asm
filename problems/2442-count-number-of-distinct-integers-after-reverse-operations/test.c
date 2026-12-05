#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countDistinctIntegers(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 13, 10, 12, 31};
    CHECK_EQ_INT(countDistinctIntegers(a1, 5), 6);

    int a2[] = {2, 2, 2};
    CHECK_EQ_INT(countDistinctIntegers(a2, 3), 1);

    int a3[] = {1, 2, 3, 4};
    CHECK_EQ_INT(countDistinctIntegers(a3, 4), 4);

    int a4[] = {100, 10};
    CHECK_EQ_INT(countDistinctIntegers(a4, 2), 3);

    int a5[] = {999};
    CHECK_EQ_INT(countDistinctIntegers(a5, 1), 1);

    int a6[] = {12, 21};
    CHECK_EQ_INT(countDistinctIntegers(a6, 2), 2);

    puts("2442. Count Number of Distinct Integers After Reverse Operations: OK");
    return 0;
}
