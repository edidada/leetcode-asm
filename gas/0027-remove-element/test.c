#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {3, 2, 2, 3};
    int e1[] = {2, 2};
    CHECK_EQ_INT(removeElement(a1, 4, 3), 2);
    CHECK_INT_ARRAY(a1, e1, 2);

    int a2[] = {0, 1, 2, 2, 3, 0, 4, 2};
    int e2[] = {0, 1, 3, 0, 4};
    CHECK_EQ_INT(removeElement(a2, 8, 2), 5);
    CHECK_INT_ARRAY(a2, e2, 5);

    int a3[] = {1};
    CHECK_EQ_INT(removeElement(a3, 1, 1), 0);

    int a4[] = {4, 5};
    int e4[] = {4, 5};
    CHECK_EQ_INT(removeElement(a4, 2, 9), 2);
    CHECK_INT_ARRAY(a4, e4, 2);

    int a5[] = {2, 2, 2};
    CHECK_EQ_INT(removeElement(a5, 3, 2), 0);

    CHECK_EQ_INT(removeElement(a5, 0, 1), 0);

    puts("27. Remove Element: OK");
    return 0;
}
