#include "test_util.h"

int *getGoodIndices(int **variables, int variablesSize, int *variablesColSize,
                    int target, int *returnSize);

int main(void)
{
    int v0[] = {2, 3, 3, 10};
    int v1[] = {3, 3, 3, 1};
    int v2[] = {6, 1, 1, 4};
    int *vars1[] = {v0, v1, v2};
    int c1[] = {4, 4, 4};
    int w1[] = {0, 2};
    int n1 = -1;
    int *r1 = getGoodIndices(vars1, 3, c1, 2, &n1);
    CHECK_EQ_INT(n1, 2);
    CHECK_INT_ARRAY(r1, w1, 2);

    int u0[] = {1, 1, 1, 1};
    int *vars2[] = {u0};
    int c2[] = {4};
    int w2[] = {0};
    int n2 = -1;
    int *r2 = getGoodIndices(vars2, 1, c2, 0, &n2);
    CHECK_EQ_INT(n2, 1);
    CHECK_INT_ARRAY(r2, w2, 1);

    int t0[] = {2, 3, 3, 5};
    int t1[] = {2, 3, 3, 10};
    int *vars3[] = {t0, t1};
    int c3[] = {4, 4};
    int w3[] = {0, 1};
    int n3 = -1;
    int *r3 = getGoodIndices(vars3, 2, c3, 2, &n3);
    CHECK_EQ_INT(n3, 2);
    CHECK_INT_ARRAY(r3, w3, 2);

    puts("2961. Double Modular Exponentiation: OK");
    return 0;
}
