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

    int a3[] = {1, 10};
    CHECK_EQ_INT(countPairs(a3, 2), 1);

    int a4[] = {123, 321};
    CHECK_EQ_INT(countPairs(a4, 2), 1);

    int a5[] = {1234, 1243};
    CHECK_EQ_INT(countPairs(a5, 2), 1);

    int a6[] = {123, 231};
    CHECK_EQ_INT(countPairs(a6, 2), 0);

    int a7[] = {5};
    CHECK_EQ_INT(countPairs(a7, 1), 0);

    int a8[] = {100, 1};
    CHECK_EQ_INT(countPairs(a8, 2), 1);

    puts("3265. Count Almost Equal Pairs I: OK");
    return 0;
}
