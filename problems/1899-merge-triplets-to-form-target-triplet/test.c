#include <stdbool.h>
#include "test_util.h"

bool mergeTriplets(int **triplets, int tripletsSize, int *tripletsColSize, int *target, int targetSize);

int main(void)
{
    int r1[3][3] = {{2, 5, 3}, {1, 8, 4}, {1, 7, 5}};
    int *t1[3] = {r1[0], r1[1], r1[2]};
    int col = 3, tg1[] = {2, 7, 5};
    CHECK(mergeTriplets(t1, 3, &col, tg1, 3));

    int r2[2][3] = {{3, 4, 5}, {4, 5, 6}};
    int *t2[2] = {r2[0], r2[1]};
    int tg2[] = {3, 5, 6};
    CHECK(!mergeTriplets(t2, 2, &col, tg2, 3));

    int r3[4][3] = {{2, 5, 3}, {2, 3, 4}, {1, 2, 5}, {5, 2, 3}};
    int *t3[4] = {r3[0], r3[1], r3[2], r3[3]};
    int tg3[] = {5, 5, 5};
    CHECK(mergeTriplets(t3, 4, &col, tg3, 3));

    puts("1899. Merge Triplets to Form Target Triplet: OK");
    return 0;
}
