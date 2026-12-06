#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long findTheArrayConcVal(int *nums, int numsSize);

int main(void)
{
    int a1[] = {7, 52, 2, 4};
    CHECK_EQ_INT(findTheArrayConcVal(a1, 4), 596);

    int a2[] = {5, 14, 13, 8};
    CHECK_EQ_INT(findTheArrayConcVal(a2, 4), 1471);

    int a3[] = {15, 15, 15};
    CHECK_EQ_INT(findTheArrayConcVal(a3, 3), 1530);

    int a4[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(findTheArrayConcVal(a4, 5), 42);

    int a5[] = {10, 20};
    CHECK_EQ_INT(findTheArrayConcVal(a5, 2), 1020);

    int a6[] = {1};
    CHECK_EQ_INT(findTheArrayConcVal(a6, 1), 1);

    puts("2562. Find the Array Concatenation Value: OK");
    return 0;
}
