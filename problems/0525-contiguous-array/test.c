#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {0, 1};
    CHECK_EQ_INT(findMaxLength(a1, 2), 2);

    int a2[] = {0, 1, 0};
    CHECK_EQ_INT(findMaxLength(a2, 3), 2);

    int a3[] = {0, 0, 0, 1, 1, 1, 0};
    CHECK_EQ_INT(findMaxLength(a3, 7), 6);

    int a4[] = {0, 0, 1, 0, 0, 0, 1, 1};
    CHECK_EQ_INT(findMaxLength(a4, 8), 6);

    int a5[] = {1, 1};
    CHECK_EQ_INT(findMaxLength(a5, 2), 0);

    puts("525. Contiguous Array: OK");
    return 0;
}