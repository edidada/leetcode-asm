#include "test_util.h"

int minimumTotal(int **triangle, int rows);

int main(void)
{
    int a0[] = {2};
    int a1[] = {3, 4};
    int a2[] = {6, 5, 7};
    int a3[] = {4, 1, 8, 3};
    int *t1[] = {a0, a1, a2, a3};
    CHECK_EQ_INT(minimumTotal(t1, 4), 11);

    int b0[] = {-10};
    int *t2[] = {b0};
    CHECK_EQ_INT(minimumTotal(t2, 1), -10);

    int c0[] = {1};
    int c1[] = {2, 3};
    int *t3[] = {c0, c1};
    CHECK_EQ_INT(minimumTotal(t3, 2), 3);

    puts("120. Triangle: OK");
    return 0;
}
