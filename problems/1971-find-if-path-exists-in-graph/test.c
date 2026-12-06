#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool validPath(int n, int **edges, int edgesSize, int *edgesColSize,
               int source, int destination);

int main(void)
{
    int e1[] = {0, 1};
    int e2[] = {1, 2};
    int e3[] = {2, 0};
    int *edges1[] = {e1, e2, e3};
    int col1[] = {2, 2, 2};
    CHECK(validPath(3, edges1, 3, col1, 0, 2));

    int e4[] = {0, 1};
    int e5[] = {0, 2};
    int e6[] = {3, 5};
    int e7[] = {5, 4};
    int e8[] = {4, 3};
    int *edges2[] = {e4, e5, e6, e7, e8};
    int col2[] = {2, 2, 2, 2, 2};
    CHECK(!validPath(6, edges2, 5, col2, 0, 5));

    CHECK(validPath(1, NULL, 0, NULL, 0, 0));

    int e9[] = {0, 7};
    int e10[] = {0, 8};
    int e11[] = {6, 1};
    int e12[] = {2, 6};
    int e13[] = {6, 8};
    int e14[] = {0, 3};
    int e15[] = {7, 8};
    int *edges3[] = {e9, e10, e11, e12, e13, e14, e15};
    int col3[] = {2, 2, 2, 2, 2, 2, 2};
    CHECK(validPath(10, edges3, 7, col3, 0, 1));

    puts("1971. Find if Path Exists in Graph: OK");
    return 0;
}
