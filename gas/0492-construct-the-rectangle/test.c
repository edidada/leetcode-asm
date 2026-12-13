#include "test_util.h"

int *constructRectangle(int area, int *returnSize);

int main(void)
{
    {
        int n = 0;
        int *r = constructRectangle(4, &n);
        CHECK_EQ_INT(n, 2);
        int expect[] = {2, 2}; CHECK_INT_ARRAY(r, expect, 2);
        free(r);
    }
    {
        int n = 0;
        int *r = constructRectangle(37, &n);
        CHECK_EQ_INT(n, 2);
        int expect[] = {37, 1}; CHECK_INT_ARRAY(r, expect, 2);
        free(r);
    }
    {
        int n = 0;
        int *r = constructRectangle(122122, &n);
        CHECK_EQ_INT(n, 2);
        int expect[] = {427, 286}; CHECK_INT_ARRAY(r, expect, 2);
        free(r);
    }
    {
        int n = 0;
        int *r = constructRectangle(1, &n);
        CHECK_EQ_INT(n, 2);
        int expect[] = {1, 1}; CHECK_INT_ARRAY(r, expect, 2);
        free(r);
    }

    puts("492. Construct the Rectangle: OK");
    return 0;
}