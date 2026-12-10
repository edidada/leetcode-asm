#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findSmallestSetOfVertices(int n, int **edges, int edgesSize,
                               int *edgesColSize, int *returnSize);

int main(void)
{
    int e0[] = {0, 1};
    int e1[] = {0, 2};
    int e2[] = {2, 5};
    int e3[] = {3, 4};
    int e4[] = {4, 2};
    int *edges1[] = {e0, e1, e2, e3, e4};
    int cols1[] = {2, 2, 2, 2, 2};
    int rs1;
    int *res1 = findSmallestSetOfVertices(6, edges1, 5, cols1, &rs1);
    int exp1[] = {0, 3};
    CHECK_EQ_INT(rs1, 2);
    CHECK_INT_ARRAY(res1, exp1, 2);

    int f0[] = {0, 1};
    int f1[] = {2, 1};
    int f2[] = {3, 1};
    int f3[] = {1, 4};
    int f4[] = {2, 4};
    int *edges2[] = {f0, f1, f2, f3, f4};
    int cols2[] = {2, 2, 2, 2, 2};
    int rs2;
    int *res2 = findSmallestSetOfVertices(5, edges2, 5, cols2, &rs2);
    int exp2[] = {0, 2, 3};
    CHECK_EQ_INT(rs2, 3);
    CHECK_INT_ARRAY(res2, exp2, 3);

    int rs3;
    int *res3 = findSmallestSetOfVertices(3, NULL, 0, NULL, &rs3);
    int exp3[] = {0, 1, 2};
    CHECK_EQ_INT(rs3, 3);
    CHECK_INT_ARRAY(res3, exp3, 3);

    int rs4;
    int *res4 = findSmallestSetOfVertices(1, NULL, 0, NULL, &rs4);
    int exp4[] = {0};
    CHECK_EQ_INT(rs4, 1);
    CHECK_INT_ARRAY(res4, exp4, 1);

    puts("1557. Minimum Number of Vertices to Reach All Nodes: OK");
    return 0;
}
