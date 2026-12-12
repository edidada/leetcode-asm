#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximizeSumOfWeights(int **edges, int edgesSize, int *edgesColSize, long long k);

static long long run(int **e, int m, long long k)
{
    int col = 3;
    return maximizeSumOfWeights(e, m, &col, k);
}

int main(void)
{
    int e1[] = {0, 1, 4};
    int *g1[] = {e1};
    CHECK_EQ_INT(run(g1, 1, 0), 0LL);
    CHECK_EQ_INT(run(g1, 1, 1), 4LL);

    int e2[] = {0, 1, 4};
    int e3[] = {1, 2, 5};
    int *g2[] = {e2, e3};
    CHECK_EQ_INT(run(g2, 2, 1), 5LL);
    CHECK_EQ_INT(run(g2, 2, 2), 9LL);

    int f1[] = {0, 1, 1};
    int f2[] = {1, 2, 3};
    int f3[] = {2, 3, 2};
    int *g3[] = {f1, f2, f3};
    CHECK_EQ_INT(run(g3, 3, 1), 3LL);
    CHECK_EQ_INT(run(g3, 3, 2), 6LL);

    int s1[] = {0, 1, 1};
    int s2[] = {0, 2, 2};
    int s3[] = {0, 3, 3};
    int *g4[] = {s1, s2, s3};
    CHECK_EQ_INT(run(g4, 3, 1), 3LL);
    CHECK_EQ_INT(run(g4, 3, 2), 5LL);
    CHECK_EQ_INT(run(g4, 3, 3), 6LL);

    puts("3367. Maximize Sum of Weights after Edge Removals: OK");
    return 0;
}
