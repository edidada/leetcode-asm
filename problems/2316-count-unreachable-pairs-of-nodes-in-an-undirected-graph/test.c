#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long countPairs(int n, int **edges, int edgesSize, int *edgesColSize);

int main(void)
{
    int p1[][2] = {{0, 1}, {0, 2}, {1, 2}};
    int *r1[] = {p1[0], p1[1], p1[2]};
    int c1[] = {2, 2, 2};
    CHECK_EQ_INT(countPairs(3, r1, 3, c1), 0);

    int p2[][2] = {{0, 2}, {0, 5}, {2, 4}, {1, 6}, {5, 4}};
    int *r2[] = {p2[0], p2[1], p2[2], p2[3], p2[4]};
    int c2[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(countPairs(7, r2, 5, c2), 14);

    CHECK_EQ_INT(countPairs(1, NULL, 0, NULL), 0);

    CHECK_EQ_INT(countPairs(4, NULL, 0, NULL), 6);

    int p3[][2] = {{0, 1}, {1, 2}, {2, 3}, {3, 4}};
    int *r3[] = {p3[0], p3[1], p3[2], p3[3]};
    int c3[] = {2, 2, 2, 2};
    CHECK_EQ_INT(countPairs(5, r3, 4, c3), 0);

    puts("2316. Count Unreachable Pairs of Nodes in an Undirected Graph: OK");
    return 0;
}
