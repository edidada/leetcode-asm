#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumLines(int **stockPrices, int stockPricesSize,
                 int *stockPricesColSize);

int main(void)
{
    int p1[][2] = {{1, 7}, {2, 6}, {3, 5}, {4, 4}, {5, 3}};
    int *r1[] = {p1[0], p1[1], p1[2], p1[3], p1[4]};
    int c1[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(minimumLines(r1, 5, c1), 1);

    int p2[][2] = {{1, 2}, {2, 3}, {3, 5}, {4, 6}};
    int *r2[] = {p2[0], p2[1], p2[2], p2[3]};
    int c2[] = {2, 2, 2, 2};
    CHECK_EQ_INT(minimumLines(r2, 4, c2), 3);

    int p3[][2] = {{1, 1}, {2, 2}};
    int *r3[] = {p3[0], p3[1]};
    int c3[] = {2, 2};
    CHECK_EQ_INT(minimumLines(r3, 2, c3), 1);

    int p4[][2] = {{1, 5}};
    int *r4[] = {p4[0]};
    int c4[] = {2};
    CHECK_EQ_INT(minimumLines(r4, 1, c4), 0);

    int p5[][2] = {{1, 1}, {2, 2}, {3, 3}, {4, 4}, {5, 6}};
    int *r5[] = {p5[0], p5[1], p5[2], p5[3], p5[4]};
    int c5[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(minimumLines(r5, 5, c5), 2);

    int p6[][2] = {{1, 1}, {50000, 50000}, {100000, 100000}};
    int *r6[] = {p6[0], p6[1], p6[2]};
    int c6[] = {2, 2, 2};
    CHECK_EQ_INT(minimumLines(r6, 3, c6), 1);

    puts("2280. Minimum Lines to Represent a Line Chart: OK");
    return 0;
}
