#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *luckyNumbers(int **matrix, int matrixSize, int *matrixColSize,
                  int *returnSize);

int main(void)
{
    int r1[] = {3, 7, 8};
    int r2[] = {9, 11, 13};
    int r3[] = {15, 16, 17};
    int *m1[] = {r1, r2, r3};
    int c1[] = {3, 3, 3};
    int size1 = 0;
    int *res1 = luckyNumbers(m1, 3, c1, &size1);
    int e1[] = {15};
    CHECK_EQ_INT(size1, 1);
    CHECK_INT_ARRAY(res1, e1, 1);

    int q1[] = {1, 10, 4, 2};
    int q2[] = {9, 3, 8, 7};
    int q3[] = {15, 16, 17, 12};
    int *m2[] = {q1, q2, q3};
    int c2[] = {4, 4, 4};
    int size2 = 0;
    int *res2 = luckyNumbers(m2, 3, c2, &size2);
    int e2[] = {12};
    CHECK_EQ_INT(size2, 1);
    CHECK_INT_ARRAY(res2, e2, 1);

    int s1[] = {7, 8};
    int s2[] = {1, 2};
    int *m3[] = {s1, s2};
    int c3[] = {2, 2};
    int size3 = 0;
    int *res3 = luckyNumbers(m3, 2, c3, &size3);
    int e3[] = {7};
    CHECK_EQ_INT(size3, 1);
    CHECK_INT_ARRAY(res3, e3, 1);

    int t1[] = {1, 2, 3};
    int t2[] = {4, 5, 6};
    int t3[] = {7, 8, 9};
    int *m4[] = {t1, t2, t3};
    int c4[] = {3, 3, 3};
    int size4 = 0;
    int *res4 = luckyNumbers(m4, 3, c4, &size4);
    int e4[] = {7};
    CHECK_EQ_INT(size4, 1);
    CHECK_INT_ARRAY(res4, e4, 1);

    puts("1380. Lucky Numbers in a Matrix: OK");
    return 0;
}
