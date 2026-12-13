#include "test_util.h"

int *findOrder(int numCourses, int **prerequisites, int prerequisitesSize,
               int *prerequisitesColSize, int *returnSize);

int main(void)
{
    {
        int p0[] = {1, 0};
        int *p[] = {p0};
        int c[] = {2};
        int n = -1;
        int *r = findOrder(2, p, 1, c, &n);
        CHECK_EQ_INT(n, 2);
        int e[] = {0, 1};
        CHECK_INT_ARRAY(r, e, 2);
    }
    {
        int p0[] = {1, 0};
        int p1[] = {2, 0};
        int p2[] = {3, 1};
        int p3[] = {3, 2};
        int *p[] = {p0, p1, p2, p3};
        int c[] = {2, 2, 2, 2};
        int n = -1;
        int *r = findOrder(4, p, 4, c, &n);
        CHECK_EQ_INT(n, 4);
        int e[] = {0, 1, 2, 3};
        CHECK_INT_ARRAY(r, e, 4);
    }
    {
        int p0[] = {1, 0};
        int p1[] = {0, 1};
        int *p[] = {p0, p1};
        int c[] = {2, 2};
        int n = -1;
        findOrder(2, p, 2, c, &n);
        CHECK_EQ_INT(n, 0);
    }
    {
        int n = -1;
        findOrder(1, NULL, 0, NULL, &n);
        CHECK_EQ_INT(n, 1);
    }

    puts("210. Course Schedule II: OK");
    return 0;
}