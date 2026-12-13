#include "leetcode.h"
#include "test_util.h"

int *eventualSafeNodes(int **graph, int graphSize, int *graphColSize, int *returnSize);

static void case1(void)
{
    int e0[] = {1, 2}, e1[] = {2, 3}, e2[] = {5}, e3[] = {0}, e4[] = {5}, e6[] = {0};
    int *g[] = {e0, e1, e2, e3, e4, NULL, e6};
    int cs[] = {2, 2, 1, 1, 1, 0, 0};
    int want[] = {2, 4, 5, 6};
    int n = 0;
    int *r = eventualSafeNodes(g, 7, cs, &n);
    CHECK_EQ_INT(n, 4);
    CHECK_INT_ARRAY(r, want, 4);
}

static void case2(void)
{
    int e0[] = {1, 2, 3, 4}, e1[] = {1, 2}, e2[] = {3, 4}, e3[] = {0, 4}, e4[] = {0};
    int *g[] = {e0, e1, e2, e3, e4};
    int cs[] = {4, 2, 2, 2, 0};
    int want[] = {4};
    int n = 0;
    int *r = eventualSafeNodes(g, 5, cs, &n);
    CHECK_EQ_INT(n, 1);
    CHECK_INT_ARRAY(r, want, 1);
}

int main(void)
{
    case1();
    case2();
    puts("802. Find Eventual Safe States: OK");
    return 0;
}
