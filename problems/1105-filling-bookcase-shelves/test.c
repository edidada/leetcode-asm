#include "test_util.h"

int minHeightShelves(int **books, int n, int *colSize, int shelfWidth);

int main(void)
{
    int a[7][2] = {{1, 1}, {2, 3}, {2, 3}, {1, 1}, {1, 1}, {1, 1}, {1, 2}};
    int *pa[7] = {a[0], a[1], a[2], a[3], a[4], a[5], a[6]};
    int c2[7] = {2, 2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(minHeightShelves(pa, 7, c2, 4), 6);

    int b[3][2] = {{1, 3}, {2, 4}, {3, 1}};
    int *pb[3] = {b[0], b[1], b[2]};
    int c3[3] = {2, 2, 2};
    CHECK_EQ_INT(minHeightShelves(pb, 3, c3, 6), 4);

    int d[1][2] = {{5, 7}};
    int *pd[1] = {d[0]};
    int c1[1] = {2};
    CHECK_EQ_INT(minHeightShelves(pd, 1, c1, 10), 7);
    puts("1105. Filling Bookcase Shelves: OK");
    return 0;
}