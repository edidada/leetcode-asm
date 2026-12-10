#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {0, 1, 0, 3, 12};
    int e1[] = {1, 3, 12, 0, 0};
    moveZeroes(a1, 5);
    CHECK_INT_ARRAY(a1, e1, 5);

    int a2[] = {0};
    int e2[] = {0};
    moveZeroes(a2, 1);
    CHECK_INT_ARRAY(a2, e2, 1);

    int a3[] = {1, 2, 3};
    int e3[] = {1, 2, 3};
    moveZeroes(a3, 3);
    CHECK_INT_ARRAY(a3, e3, 3);

    int a4[] = {0, 0, 0};
    int e4[] = {0, 0, 0};
    moveZeroes(a4, 3);
    CHECK_INT_ARRAY(a4, e4, 3);

    int a5[] = {1, 0, 1};
    int e5[] = {1, 1, 0};
    moveZeroes(a5, 3);
    CHECK_INT_ARRAY(a5, e5, 3);

    moveZeroes(NULL, 0);

    int a6[] = {-1, 0, -2, 0, 3};
    int e6[] = {-1, -2, 3, 0, 0};
    moveZeroes(a6, 5);
    CHECK_INT_ARRAY(a6, e6, 5);

    puts("283. Move Zeroes: OK");
    return 0;
}
