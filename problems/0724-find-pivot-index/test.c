#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 7, 3, 6, 5, 6};
    CHECK_EQ_INT(pivotIndex(a1, 6), 3);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(pivotIndex(a2, 3), -1);

    int a3[] = {2, 1, -1};
    CHECK_EQ_INT(pivotIndex(a3, 3), 0);

    int a4[] = {1};
    CHECK_EQ_INT(pivotIndex(a4, 1), 0);

    int a5[] = {-1, -1, -1, 0, 1, 1};
    CHECK_EQ_INT(pivotIndex(a5, 6), 0);

    int a6[] = {0, 0, 0, 0};
    CHECK_EQ_INT(pivotIndex(a6, 4), 0);

    puts("724. Find Pivot Index: OK");
    return 0;
}
