#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countPairs(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 12, 30, 17, 21};
    CHECK_EQ_INT(countPairs(a1, 5), 2);

    int a2[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(countPairs(a2, 5), 10);

    int a3[] = {123, 321, 123};
    CHECK_EQ_INT(countPairs(a3, 3), 3);

    int a4[] = {1, 10, 100};
    CHECK_EQ_INT(countPairs(a4, 3), 3);

    int a5[] = {1234, 4321};
    CHECK_EQ_INT(countPairs(a5, 2), 0);

    int a6[] = {7};
    CHECK_EQ_INT(countPairs(a6, 1), 0);

    int a7[] = {12, 21, 33, 33, 12};
    CHECK_EQ_INT(countPairs(a7, 5), 4);

    puts("3267. Count Almost Equal Pairs II: OK");
    return 0;
}
