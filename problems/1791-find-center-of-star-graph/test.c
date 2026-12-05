#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int findCenter(int **edges, int edgesSize, int *edgesColSize);

int main(void)
{
    int e1[] = {1, 2};
    int e2[] = {2, 3};
    int e3[] = {4, 2};
    int *edges1[] = {e1, e2, e3};
    int cols1[] = {2, 2, 2};
    CHECK_EQ_INT(findCenter(edges1, 3, cols1), 2);

    int f1[] = {1, 2};
    int f2[] = {5, 1};
    int f3[] = {1, 3};
    int f4[] = {1, 4};
    int *edges2[] = {f1, f2, f3, f4};
    int cols2[] = {2, 2, 2, 2};
    CHECK_EQ_INT(findCenter(edges2, 4, cols2), 1);

    int g1[] = {1, 2};
    int g2[] = {2, 3};
    int *edges3[] = {g1, g2};
    int cols3[] = {2, 2};
    CHECK_EQ_INT(findCenter(edges3, 2, cols3), 2);

    int h1[] = {7, 3};
    int h2[] = {3, 9};
    int *edges4[] = {h1, h2};
    int cols4[] = {2, 2};
    CHECK_EQ_INT(findCenter(edges4, 2, cols4), 3);

    int i1[] = {10, 1};
    int i2[] = {2, 10};
    int i3[] = {10, 3};
    int *edges5[] = {i1, i2, i3};
    int cols5[] = {2, 2, 2};
    CHECK_EQ_INT(findCenter(edges5, 3, cols5), 10);

    int j1[] = {4, 5};
    int j2[] = {5, 6};
    int j3[] = {6, 5};
    int *edges6[] = {j1, j2, j3};
    int cols6[] = {2, 2, 2};
    CHECK_EQ_INT(findCenter(edges6, 3, cols6), 5);

    puts("1791. Find Center of Star Graph: OK");
    return 0;
}
