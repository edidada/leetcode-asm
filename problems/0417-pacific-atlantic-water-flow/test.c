#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int r0[] = {1, 2, 2, 3, 5};
    int r1[] = {3, 2, 3, 4, 4};
    int r2[] = {2, 4, 5, 3, 1};
    int r3[] = {6, 7, 1, 4, 5};
    int r4[] = {5, 1, 1, 2, 4};
    int *h[] = {r0, r1, r2, r3, r4};
    int cs[] = {5, 5, 5, 5, 5};

    int size = 0;
    int *cols = 0;
    int **res = pacificAtlantic(h, 5, cs, &size, &cols);
    CHECK_EQ_INT(size, 7);
    int exp[][2] = {{0,4},{1,3},{1,4},{2,2},{3,0},{3,1},{4,0}};
    for (int i = 0; i < size; i++) {
        CHECK_EQ_INT(cols[i], 2);
        CHECK_EQ_INT(res[i][0], exp[i][0]);
        CHECK_EQ_INT(res[i][1], exp[i][1]);
    }

    int q0[] = {1, 1};
    int q1[] = {1, 1};
    int *h2[] = {q0, q1};
    int cs2[] = {2, 2};
    res = pacificAtlantic(h2, 2, cs2, &size, &cols);
    CHECK_EQ_INT(size, 4);

    int s0[] = {3};
    int *h3[] = {s0};
    int cs3[] = {1};
    res = pacificAtlantic(h3, 1, cs3, &size, &cols);
    CHECK_EQ_INT(size, 1);
    CHECK_EQ_INT(res[0][0], 0);
    CHECK_EQ_INT(res[0][1], 0);

    puts("417. Pacific Atlantic Water Flow: OK");
    return 0;
}