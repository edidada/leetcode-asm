#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxStarSum(int *vals, int valsSize, int **edges, int edgesSize,
               int *edgesColSize, int k);

int main(void)
{
    int v1[] = {1, 2, 3};
    int e1a[] = {0, 1};
    int e1b[] = {1, 2};
    int *edges1[] = {e1a, e1b};
    int col1[] = {2, 2};
    CHECK_EQ_INT(maxStarSum(v1, 3, edges1, 2, col1, 1), 5);
    CHECK_EQ_INT(maxStarSum(v1, 3, edges1, 2, col1, 2), 6);

    int v2[] = {5};
    CHECK_EQ_INT(maxStarSum(v2, 1, NULL, 0, NULL, 0), 5);

    int v3[] = {1, 2, 3, 4, 10};
    int e3a[] = {0, 1};
    int e3b[] = {0, 2};
    int e3c[] = {0, 3};
    int e3d[] = {0, 4};
    int *edges3[] = {e3a, e3b, e3c, e3d};
    int col3[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxStarSum(v3, 5, edges3, 4, col3, 2), 15);
    CHECK_EQ_INT(maxStarSum(v3, 5, edges3, 4, col3, 0), 10);

    int v4[] = {-5, -2, -3};
    int e4a[] = {0, 1};
    int *edges4[] = {e4a};
    int col4[] = {2};
    CHECK_EQ_INT(maxStarSum(v4, 3, edges4, 1, col4, 1), -2);

    int v5[] = {1, 10, 2};
    int e5a[] = {1, 0};
    int e5b[] = {1, 2};
    int *edges5[] = {e5a, e5b};
    int col5[] = {2, 2};
    CHECK_EQ_INT(maxStarSum(v5, 3, edges5, 2, col5, 5), 13);

    puts("2497. Maximum Star Sum of a Graph: OK");
    return 0;
}
