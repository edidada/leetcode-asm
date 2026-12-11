#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minScore(int n, int **roads, int roadsSize, int *roadsColSize);

int main(void)
{
    int a1[] = {1, 2, 9};
    int a2[] = {2, 3, 6};
    int a3[] = {2, 4, 5};
    int a4[] = {1, 4, 7};
    int *roads1[] = {a1, a2, a3, a4};
    int col1[] = {3, 3, 3, 3};
    CHECK_EQ_INT(minScore(4, roads1, 4, col1), 5);

    int b1[] = {1, 2, 2};
    int b2[] = {1, 3, 4};
    int b3[] = {1, 4, 5};
    int *roads2[] = {b1, b2, b3};
    int col2[] = {3, 3, 3};
    CHECK_EQ_INT(minScore(4, roads2, 3, col2), 2);

    int c1[] = {1, 2, 3};
    int *roads3[] = {c1};
    int col3[] = {3};
    CHECK_EQ_INT(minScore(2, roads3, 1, col3), 3);

    int d1[] = {1, 2, 10};
    int d2[] = {2, 3, 1};
    int d3[] = {3, 4, 7};
    int d4[] = {4, 5, 3};
    int *roads4[] = {d1, d2, d3, d4};
    int col4[] = {3, 3, 3, 3};
    CHECK_EQ_INT(minScore(5, roads4, 4, col4), 1);

    int e1[] = {1, 2, 5};
    int e2[] = {2, 3, 5};
    int e3[] = {1, 3, 9};
    int *roads5[] = {e1, e2, e3};
    int col5[] = {3, 3, 3};
    CHECK_EQ_INT(minScore(3, roads5, 3, col5), 5);

    puts("2492. Minimum Score of a Path Between Two Cities: OK");
    return 0;
}
