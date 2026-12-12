#include "test_util.h"

int findChampion(int n, int **edges, int edgesSize, int *edgesColSize);

int main(void)
{
    int e1_0[] = {0, 1};
    int e1_1[] = {1, 2};
    int *e1[] = {e1_0, e1_1};
    int c1[] = {2, 2};
    CHECK_EQ_INT(findChampion(3, e1, 2, c1), 0);

    int e2_0[] = {0, 2};
    int e2_1[] = {1, 3};
    int e2_2[] = {1, 2};
    int *e2[] = {e2_0, e2_1, e2_2};
    int c2[] = {2, 2, 2};
    CHECK_EQ_INT(findChampion(4, e2, 3, c2), -1);

    int c3[] = {2};
    CHECK_EQ_INT(findChampion(1, NULL, 0, c3), 0);

    int e4_0[] = {0, 1};
    int *e4[] = {e4_0};
    int c4[] = {2};
    CHECK_EQ_INT(findChampion(2, e4, 1, c4), 0);

    puts("2924. Find Champion II: OK");
    return 0;
}
