#include <stdio.h>
#include <math.h>
#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

static int cmp_int(const void *a, const void *b)
{
    int x = *(const int *)a, y = *(const int *)b;
    return (x > y) - (x < y);
}

int main(void)
{
    MedianFinder *m = medianFinderCreate();
    medianFinderAddNum(m, 1);
    medianFinderAddNum(m, 2);
    CHECK(fabs(medianFinderFindMedian(m) - 1.5) < 1e-9);
    medianFinderAddNum(m, 3);
    CHECK(fabs(medianFinderFindMedian(m) - 2.0) < 1e-9);
    medianFinderAddNum(m, 4);
    CHECK(fabs(medianFinderFindMedian(m) - 2.5) < 1e-9);
    medianFinderAddNum(m, 5);
    CHECK(fabs(medianFinderFindMedian(m) - 3.0) < 1e-9);

    /* 交替极值 */
    MedianFinder *m2 = medianFinderCreate();
    medianFinderAddNum(m2, -100);
    CHECK(fabs(medianFinderFindMedian(m2) + 100.0) < 1e-9);
    medianFinderAddNum(m2, 100);
    CHECK(fabs(medianFinderFindMedian(m2) - 0.0) < 1e-9);
    medianFinderAddNum(m2, -100);
    CHECK(fabs(medianFinderFindMedian(m2) + 100.0) < 1e-9);

    /* 与排序数组对照，逐个插入 300 个伪随机数 */
    MedianFinder *m3 = medianFinderCreate();
    int vals[300];
    unsigned st = 0xC0FFEE;
    for (int k = 0; k < 300; k++) {
        st = st * 1664525u + 1013904223u;
        int v = (int)((st >> 8) % 2001u) - 1000;
        vals[k] = v;
        medianFinderAddNum(m3, v);
        int tmp[300];
        for (int j = 0; j <= k; j++)
            tmp[j] = vals[j];
        qsort(tmp, k + 1, sizeof(int), cmp_int);
        double exp = (k % 2 == 0) ? (double)tmp[k / 2]
                                  : ((double)tmp[k / 2] + (double)tmp[k / 2 + 1]) / 2.0;
        double got = medianFinderFindMedian(m3);
        if (fabs(got - exp) > 1e-9) {
            fprintf(stderr, "FAIL k=%d expected %f got %f\n", k, exp, got);
            return 1;
        }
    }

    puts("295. Find Median from Data Stream: OK");
    return 0;
}