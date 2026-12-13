#include "test_util.h"

int *findMinHeightTrees(int n, int **edges, int edgesSize, int *edgesColSize, int *returnSize);

int main(void)
{
    {
        int e0[] = {1, 0};
        int e1[] = {1, 2};
        int e2[] = {1, 3};
        int *e[] = {e0, e1, e2};
        int c[] = {2, 2, 2};
        int n = -1;
        int *r = findMinHeightTrees(4, e, 3, c, &n);
        CHECK_EQ_INT(n, 1);
        int want[] = {1};
        CHECK_INT_ARRAY(r, want, 1);
    }
    {
        int e0[] = {3, 0};
        int e1[] = {3, 1};
        int e2[] = {3, 2};
        int e3[] = {3, 4};
        int e4[] = {5, 4};
        int *e[] = {e0, e1, e2, e3, e4};
        int c[] = {2, 2, 2, 2, 2};
        int n = -1;
        int *r = findMinHeightTrees(6, e, 5, c, &n);
        CHECK_EQ_INT(n, 2);
        int want[] = {3, 4};
        CHECK_INT_ARRAY(r, want, 2);
    }
    {
        int n = -1;
        int *r = findMinHeightTrees(1, NULL, 0, NULL, &n);
        CHECK_EQ_INT(n, 1);
        int want[] = {0};
        CHECK_INT_ARRAY(r, want, 1);
    }
    {
        int e0[] = {0, 1};
        int *e[] = {e0};
        int c[] = {2};
        int n = -1;
        int *r = findMinHeightTrees(2, e, 1, c, &n);
        CHECK_EQ_INT(n, 2);
        int want[] = {0, 1};
        CHECK_INT_ARRAY(r, want, 2);
    }

    puts("310. Minimum Height Trees: OK");
    return 0;
}