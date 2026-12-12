#include "test_util.h"

int countSubmatrices(int **grid, int gridSize, int *gridColSize, int k);

int main(void)
{
    int g1_0[] = {7, 6, 3};
    int g1_1[] = {6, 6, 1};
    int *g1[] = {g1_0, g1_1};
    int c1[] = {3, 3};
    CHECK_EQ_INT(countSubmatrices(g1, 2, c1, 18), 4);

    int g2_0[] = {7, 2, 9};
    int g2_1[] = {1, 5, 0};
    int g2_2[] = {2, 6, 6};
    int *g2[] = {g2_0, g2_1, g2_2};
    int c2[] = {3, 3, 3};
    CHECK_EQ_INT(countSubmatrices(g2, 3, c2, 20), 6);

    int g3_0[] = {1};
    int *g3[] = {g3_0};
    int c3[] = {1};
    CHECK_EQ_INT(countSubmatrices(g3, 1, c3, 1), 1);

    int g4_0[] = {5};
    int *g4[] = {g4_0};
    int c4[] = {1};
    CHECK_EQ_INT(countSubmatrices(g4, 1, c4, 1), 0);

    puts("3070. Count Submatrices with Top-Left Element and Sum Less Than k: OK");
    return 0;
}
