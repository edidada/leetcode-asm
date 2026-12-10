#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minTrioDegree(int n, int **edges, int edgesSize, int *edgesColSize);

int main(void)
{
    int a0[] = {1, 2};
    int a1[] = {1, 3};
    int a2[] = {3, 2};
    int a3[] = {4, 1};
    int a4[] = {5, 2};
    int a5[] = {3, 6};
    int *edges1[] = {a0, a1, a2, a3, a4, a5};
    int cols1[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(minTrioDegree(6, edges1, 6, cols1), 3);

    int b0[] = {1, 3};
    int b1[] = {4, 1};
    int b2[] = {4, 3};
    int b3[] = {2, 5};
    int b4[] = {5, 6};
    int b5[] = {6, 7};
    int b6[] = {5, 7};
    int *edges2[] = {b0, b1, b2, b3, b4, b5, b6};
    int cols2[] = {2, 2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(minTrioDegree(7, edges2, 7, cols2), 0);

    CHECK_EQ_INT(minTrioDegree(4, NULL, 0, NULL), -1);

    int c0[] = {1, 2};
    int c1[] = {2, 3};
    int c2[] = {3, 1};
    int *edges3[] = {c0, c1, c2};
    int cols3[] = {2, 2, 2};
    CHECK_EQ_INT(minTrioDegree(5, edges3, 3, cols3), 0);

    puts("1761. Minimum Degree of a Connected Trio in a Graph: OK");
    return 0;
}
