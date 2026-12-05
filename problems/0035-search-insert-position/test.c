#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 3, 5, 6};
    CHECK_EQ_INT(searchInsert(a1, 4, 5), 2);
    CHECK_EQ_INT(searchInsert(a1, 4, 2), 1);
    CHECK_EQ_INT(searchInsert(a1, 4, 7), 4);
    CHECK_EQ_INT(searchInsert(a1, 4, 0), 0);

    int a2[] = {1};
    CHECK_EQ_INT(searchInsert(a2, 1, 0), 0);
    CHECK_EQ_INT(searchInsert(a2, 1, 1), 0);
    CHECK_EQ_INT(searchInsert(a2, 1, 2), 1);

    int a3[] = {1, 3, 5, 7, 9};
    CHECK_EQ_INT(searchInsert(a3, 5, 3), 1);
    CHECK_EQ_INT(searchInsert(a3, 5, 4), 2);
    CHECK_EQ_INT(searchInsert(a3, 5, 9), 4);
    CHECK_EQ_INT(searchInsert(a3, 5, 0), 0);
    CHECK_EQ_INT(searchInsert(a3, 5, 10), 5);

    puts("35. Search Insert Position: OK");
    return 0;
}
