#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a0[] = {1, 2, 3};
    int a1[] = {4, 5};
    int a2[] = {1, 2, 3};
    int *arr1[] = {a0, a1, a2};
    int col1[] = {3, 2, 3};
    CHECK_EQ_INT(maxDistance(arr1, 3, col1), 4);

    int b0[] = {1};
    int b1[] = {1};
    int *arr2[] = {b0, b1};
    int col2[] = {1, 1};
    CHECK_EQ_INT(maxDistance(arr2, 2, col2), 0);

    int c0[] = {1, 4};
    int c1[] = {0, 5};
    int *arr3[] = {c0, c1};
    int col3[] = {2, 2};
    CHECK_EQ_INT(maxDistance(arr3, 2, col3), 4);

    puts("624. Maximum Distance in Arrays: OK");
    return 0;
}