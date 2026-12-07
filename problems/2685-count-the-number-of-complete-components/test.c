#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int countCompleteComponents(int n, int **edges, int edgesSize,
                            int *edgesColSize);

int main(void)
{
    int e1a[] = {0, 1};
    int e1b[] = {0, 2};
    int e1c[] = {1, 2};
    int e1d[] = {3, 4};
    int e1e[] = {3, 5};
    int *edges1[] = {e1a, e1b, e1c, e1d, e1e};
    int c1[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(countCompleteComponents(6, edges1, 5, c1), 1);

    int e2a[] = {0, 1};
    int e2b[] = {0, 2};
    int e2c[] = {1, 2};
    int e2d[] = {3, 4};
    int e2e[] = {3, 5};
    int e2f[] = {4, 5};
    int *edges2[] = {e2a, e2b, e2c, e2d, e2e, e2f};
    int c2[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(countCompleteComponents(6, edges2, 6, c2), 2);

    CHECK_EQ_INT(countCompleteComponents(1, NULL, 0, NULL), 1);

    int e3a[] = {0, 1};
    int *edges3[] = {e3a};
    int c3[] = {2};
    CHECK_EQ_INT(countCompleteComponents(2, edges3, 1, c3), 1);

    int e4a[] = {0, 1};
    int e4b[] = {1, 2};
    int e4c[] = {2, 3};
    int e4d[] = {3, 0};
    int *edges4[] = {e4a, e4b, e4c, e4d};
    int c4[] = {2, 2, 2, 2};
    CHECK_EQ_INT(countCompleteComponents(4, edges4, 4, c4), 0);

    puts("2685. Count the Number of Complete Components: OK");
    return 0;
}
