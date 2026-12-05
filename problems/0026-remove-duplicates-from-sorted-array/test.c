#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 1, 2};
    int e1[] = {1, 2};
    CHECK_EQ_INT(removeDuplicates(a1, 3), 2);
    CHECK_INT_ARRAY(a1, e1, 2);

    int a2[] = {0, 0, 1, 1, 1, 2, 2, 3, 3, 4};
    int e2[] = {0, 1, 2, 3, 4};
    CHECK_EQ_INT(removeDuplicates(a2, 10), 5);
    CHECK_INT_ARRAY(a2, e2, 5);

    int a3[] = {1};
    CHECK_EQ_INT(removeDuplicates(a3, 1), 1);
    CHECK_EQ_INT(a3[0], 1);

    int a4[] = {1, 2, 3, 4};
    int e4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(removeDuplicates(a4, 4), 4);
    CHECK_INT_ARRAY(a4, e4, 4);

    int a5[] = {-3, -3, -2, -1, -1, 0, 0};
    int e5[] = {-3, -2, -1, 0};
    CHECK_EQ_INT(removeDuplicates(a5, 7), 4);
    CHECK_INT_ARRAY(a5, e5, 4);

    CHECK_EQ_INT(removeDuplicates(a3, 0), 0);

    puts("26. Remove Duplicates from Sorted Array: OK");
    return 0;
}
