#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 2, 3, 0, 0, 0};
    int b1[] = {2, 5, 6};
    int e1[] = {1, 2, 2, 3, 5, 6};
    merge(a1, 3, b1, 3);
    CHECK_INT_ARRAY(a1, e1, 6);

    int a2[] = {1};
    merge(a2, 1, NULL, 0);
    CHECK_EQ_INT(a2[0], 1);

    int a3[] = {0, 0, 0};
    int b3[] = {1, 2, 3};
    int e3[] = {1, 2, 3};
    merge(a3, 0, b3, 3);
    CHECK_INT_ARRAY(a3, e3, 3);

    int a4[] = {-5, -1, 0, 4, 0, 0, 0, 0};
    int b4[] = {-9, -2, 3, 8};
    int e4[] = {-9, -5, -2, -1, 0, 3, 4, 8};
    merge(a4, 4, b4, 4);
    CHECK_INT_ARRAY(a4, e4, 8);

    int a5[] = {1, 1, 1, 0, 0, 0};
    int b5[] = {1, 1, 1};
    int e5[] = {1, 1, 1, 1, 1, 1};
    merge(a5, 3, b5, 3);
    CHECK_INT_ARRAY(a5, e5, 6);

    puts("88. Merge Sorted Array: OK");
    return 0;
}
