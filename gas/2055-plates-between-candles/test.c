#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *platesBetweenCandles(char *s, int **queries, int queriesSize,
                          int *queriesColSize, int *returnSize);

int main(void)
{
    int sz = 0;

    char s1[] = "**|**|***|";
    int q1a[] = {2, 5}, q1b[] = {5, 9};
    int *qs1[] = {q1a, q1b};
    int qc1[] = {2, 2};
    int *r1 = platesBetweenCandles(s1, qs1, 2, qc1, &sz);
    int e1[] = {2, 3};
    CHECK_EQ_INT(sz, 2);
    CHECK_INT_ARRAY(r1, e1, 2);

    char s2[] = "***|**|*****|**||**|*";
    int q2a[] = {1, 17}, q2b[] = {4, 5}, q2c[] = {14, 17};
    int q2d[] = {5, 11}, q2e[] = {15, 16};
    int *qs2[] = {q2a, q2b, q2c, q2d, q2e};
    int qc2[] = {2, 2, 2, 2, 2};
    int *r2 = platesBetweenCandles(s2, qs2, 5, qc2, &sz);
    int e2[] = {9, 0, 0, 0, 0};
    CHECK_EQ_INT(sz, 5);
    CHECK_INT_ARRAY(r2, e2, 5);

    char s3[] = "|*|";
    int q3a[] = {0, 2};
    int *qs3[] = {q3a};
    int qc3[] = {2};
    int *r3 = platesBetweenCandles(s3, qs3, 1, qc3, &sz);
    int e3[] = {1};
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    char s4[] = "*|*";
    int q4a[] = {0, 2};
    int *qs4[] = {q4a};
    int qc4[] = {2};
    int *r4 = platesBetweenCandles(s4, qs4, 1, qc4, &sz);
    int e4[] = {0};
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r4, e4, 1);

    char s5[] = "||**||";
    int q5a[] = {2, 3};
    int *qs5[] = {q5a};
    int qc5[] = {2};
    int *r5 = platesBetweenCandles(s5, qs5, 1, qc5, &sz);
    int e5[] = {0};
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r5, e5, 1);

    puts("2055. Plates Between Candles: OK");
    return 0;
}
