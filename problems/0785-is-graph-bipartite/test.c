#include "leetcode.h"
#include "test_util.h"

int isBipartite(int **graph, int graphSize, int *graphColSize);

int main(void)
{
    int e0[] = {1, 3}, e1[] = {0, 2}, e2[] = {1, 3}, e3[] = {0, 2};
    int *g1[] = {e0, e1, e2, e3};
    int cs1[] = {2, 2, 2, 2};
    CHECK(isBipartite(g1, 4, cs1) != 0);

    int f0[] = {1, 2, 3}, f1[] = {0, 2}, f2[] = {0, 1, 3}, f3[] = {0, 2};
    int *g2[] = {f0, f1, f2, f3};
    int cs2[] = {3, 2, 3, 2};
    CHECK(isBipartite(g2, 4, cs2) == 0);

    int h0[] = {2, 3}, h1[] = {3}, h2[] = {0}, h3[] = {0, 1};
    int *g3[] = {h0, h1, h2, h3};
    int cs3[] = {2, 1, 1, 2};
    CHECK(isBipartite(g3, 4, cs3) != 0);

    int *g4[] = {0};
    int cs4[] = {0};
    CHECK(isBipartite(g4, 1, cs4) != 0);

    puts("785. Is Graph Bipartite?: OK");
    return 0;
}
