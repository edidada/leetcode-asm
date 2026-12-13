#include "test_util.h"

int **reconstructQueue(int **people, int peopleSize, int *peopleColSize,
                       int *returnSize, int **returnColumnSizes);

static void check(int **in, int n, int **expect)
{
    int rs = -1;
    int *cols = NULL;
    int **got = reconstructQueue(in, n, NULL, &rs, &cols);
    CHECK_EQ_INT(rs, n);
    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(cols[i], 2);
        CHECK_EQ_INT(got[i][0], expect[i][0]);
        CHECK_EQ_INT(got[i][1], expect[i][1]);
    }
}

int main(void)
{
    {
        int p0[] = {7, 0};
        int p1[] = {4, 4};
        int p2[] = {7, 1};
        int p3[] = {5, 0};
        int p4[] = {6, 1};
        int p5[] = {5, 2};
        int *p[] = {p0, p1, p2, p3, p4, p5};
        int e0[] = {5, 0};
        int e1[] = {7, 0};
        int e2[] = {5, 2};
        int e3[] = {6, 1};
        int e4[] = {4, 4};
        int e5[] = {7, 1};
        int *e[] = {e0, e1, e2, e3, e4, e5};
        check(p, 6, e);
    }
    {
        int p0[] = {6, 0};
        int p1[] = {5, 0};
        int p2[] = {4, 0};
        int p3[] = {3, 2};
        int p4[] = {2, 2};
        int p5[] = {1, 4};
        int *p[] = {p0, p1, p2, p3, p4, p5};
        int e0[] = {4, 0};
        int e1[] = {5, 0};
        int e2[] = {2, 2};
        int e3[] = {3, 2};
        int e4[] = {1, 4};
        int e5[] = {6, 0};
        int *e[] = {e0, e1, e2, e3, e4, e5};
        check(p, 6, e);
    }

    puts("406. Queue Reconstruction by Height: OK");
    return 0;
}