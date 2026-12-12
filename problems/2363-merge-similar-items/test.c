#include <stdbool.h>
#include "test_util.h"

int **mergeSimilarItems(int **items1, int items1Size, int *items1ColSize,
                        int **items2, int items2Size, int *items2ColSize,
                        int *returnSize, int **returnColumnSizes);

int main(void)
{
    int a0[2] = {1, 1};
    int a1[2] = {4, 5};
    int a2[2] = {3, 8};
    int *it1[3] = {a0, a1, a2};
    int c1[3] = {2, 2, 2};
    int b0[2] = {3, 1};
    int b1[2] = {1, 5};
    int *it2[2] = {b0, b1};
    int c2[2] = {2, 2};
    int rs = 0;
    int *rcs = 0;
    int **out = mergeSimilarItems(it1, 3, c1, it2, 2, c2, &rs, &rcs);
    CHECK_EQ_INT(rs, 3);
    CHECK_EQ_INT(rcs[0], 2);
    CHECK_EQ_INT(out[0][0], 1); CHECK_EQ_INT(out[0][1], 6);
    CHECK_EQ_INT(out[1][0], 3); CHECK_EQ_INT(out[1][1], 9);
    CHECK_EQ_INT(out[2][0], 4); CHECK_EQ_INT(out[2][1], 5);

    int d0[2] = {1, 3};
    int *one[1] = {d0};
    int cd[1] = {2};
    int e0[2] = {2, 6};
    int *two[1] = {e0};
    int ce[1] = {2};
    int rs2 = 0;
    int *rcs2 = 0;
    int **out2 = mergeSimilarItems(one, 1, cd, two, 1, ce, &rs2, &rcs2);
    CHECK_EQ_INT(rs2, 2);
    CHECK_EQ_INT(out2[0][0], 1);
    CHECK_EQ_INT(out2[1][0], 2);

    puts("2363. Merge Similar Items: OK");
    return 0;
}