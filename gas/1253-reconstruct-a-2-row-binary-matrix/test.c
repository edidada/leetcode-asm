#include <stddef.h>
#include "test_util.h"

int **reconstructMatrix(int upper, int lower, int *colsum, int colsumSize,
                        int *returnSize, int ***returnColumnSizes);

int main(void)
{
    int c1[3] = {1, 1, 1};
    int n1 = 0;
    int *rcs1 = NULL;
    int **r1 = reconstructMatrix(2, 1, c1, 3, &n1, (int ***)&rcs1);
    CHECK_EQ_INT(n1, 2);
    CHECK_EQ_INT(rcs1[0], 3);
    int s1[3] = {0, 0, 0};
    for (int i = 0; i < 3; i++) {
        CHECK_EQ_INT(r1[0][i] + r1[1][i], c1[i]);
        s1[0] += r1[0][i];
        s1[1] += r1[1][i];
    }
    CHECK_EQ_INT(s1[0], 2);
    CHECK_EQ_INT(s1[1], 1);

    int c2[4] = {2, 2, 1, 1};
    int n2 = 0;
    int *rcs2 = NULL;
    int **r2 = reconstructMatrix(2, 3, c2, 4, &n2, (int ***)&rcs2);
    CHECK_EQ_INT(n2, 0);
    CHECK(r2 == NULL);

    int c3[1] = {2};
    int n3 = 0;
    int *rcs3 = NULL;
    int **r3 = reconstructMatrix(1, 1, c3, 1, &n3, (int ***)&rcs3);
    CHECK_EQ_INT(n3, 2);
    CHECK_EQ_INT(r3[0][0], 1);
    CHECK_EQ_INT(r3[1][0], 1);

    int c4[3] = {1, 0, 1};
    int n4 = 0;
    int *rcs4 = NULL;
    int **r4 = reconstructMatrix(1, 1, c4, 3, &n4, (int ***)&rcs4);
    CHECK_EQ_INT(n4, 2);
    CHECK_EQ_INT(r4[0][0] + r4[0][2], 1);
    CHECK_EQ_INT(r4[0][1], 0);
    puts("1253. Reconstruct a 2-Row Binary Matrix: OK");
    return 0;
}