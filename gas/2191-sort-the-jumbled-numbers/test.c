#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *sortJumbled(int *mapping, int mappingSize, int *nums, int numsSize,
                 int *returnSize);

int main(void)
{
    int map1[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9};
    int a1[] = {789, 456, 123};
    int e1[] = {123, 456, 789};
    int rs = -1;
    int *r = sortJumbled(map1, 10, a1, 3, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(r, e1, 3);

    int map2[] = {9, 8, 7, 6, 5, 4, 3, 2, 1, 0};
    int a2[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9};
    int e2[] = {9, 8, 7, 6, 5, 4, 3, 2, 1, 0};
    r = sortJumbled(map2, 10, a2, 10, &rs);
    CHECK_EQ_INT(rs, 10);
    CHECK_INT_ARRAY(r, e2, 10);

    int map3[] = {8, 9, 4, 0, 2, 1, 3, 5, 7, 6};
    int a3[] = {991, 338, 38};
    int e3[] = {338, 38, 991};
    r = sortJumbled(map3, 10, a3, 3, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(r, e3, 3);

    int map4[] = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0};
    int a4[] = {0, 10, 1};
    int e4[] = {0, 10, 1};
    r = sortJumbled(map4, 10, a4, 3, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(r, e4, 3);

    int a5[] = {10, 2, 1};
    int e5[] = {1, 2, 10};
    r = sortJumbled(map1, 10, a5, 3, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(r, e5, 3);

    int map6[] = {9, 9, 9, 9, 9, 9, 9, 9, 9, 9};
    int a6[] = {1000000000, 0};
    int e6[] = {0, 1000000000};
    r = sortJumbled(map6, 10, a6, 2, &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_INT_ARRAY(r, e6, 2);

    int a7[] = {12, 21};
    int e7[] = {21, 12};
    r = sortJumbled(map2, 10, a7, 2, &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_INT_ARRAY(r, e7, 2);

    int a8[] = {3, 1, 2};
    int e8[] = {3, 1, 2};
    r = sortJumbled(map4, 10, a8, 3, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(r, e8, 3);

    puts("2191. Sort the Jumbled Numbers: OK");
    return 0;
}
