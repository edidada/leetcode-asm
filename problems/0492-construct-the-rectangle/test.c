#include "leetcode.h"
#include "test_util.h"

int *constructRectangle(int area, int *returnSize);

int main(void)
{
    int n = 0;
    int *r = constructRectangle(4, &n);
    CHECK_EQ_INT(n, 2);
    int e[] = {2, 2};
    CHECK_INT_ARRAY(r, e, 2);

    int n2 = 0;
    int *r2 = constructRectangle(37, &n2);
    int e2[] = {37, 1};
    CHECK_INT_ARRAY(r2, e2, 2);

    int n3 = 0;
    int *r3 = constructRectangle(122122, &n3);
    int e3[] = {427, 286};
    CHECK_INT_ARRAY(r3, e3, 2);

    int n4 = 0;
    int *r4 = constructRectangle(1, &n4);
    int e4[] = {1, 1};
    CHECK_INT_ARRAY(r4, e4, 2);

    puts("492. Construct the Rectangle: OK");
    return 0;
}
