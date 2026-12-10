#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findLonely(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {10, 6, 5, 8};
    int e1[] = {8, 10};
    int rs = -1;
    int *r = findLonely(a1, 4, &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_INT_ARRAY(r, e1, 2);

    int a2[] = {1, 3, 5, 3};
    int e2[] = {1, 5};
    r = findLonely(a2, 4, &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_INT_ARRAY(r, e2, 2);

    int a3[] = {0, 0};
    r = findLonely(a3, 2, &rs);
    CHECK_EQ_INT(rs, 0);

    int a4[] = {7};
    int e4[] = {7};
    r = findLonely(a4, 1, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_INT_ARRAY(r, e4, 1);

    int a5[] = {0, 2, 3};
    int e5[] = {0};
    r = findLonely(a5, 3, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_INT_ARRAY(r, e5, 1);

    int a6[] = {1, 2, 3, 4, 5};
    r = findLonely(a6, 5, &rs);
    CHECK_EQ_INT(rs, 0);

    int a7[] = {100000, 99999};
    r = findLonely(a7, 2, &rs);
    CHECK_EQ_INT(rs, 0);

    puts("2150. Find All Lonely Numbers in the Array: OK");
    return 0;
}
