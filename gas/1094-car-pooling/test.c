#include <stdbool.h>
#include "test_util.h"

int carPooling(int **trips, int n, int *colSize, int capacity);

int main(void)
{
    int a[2][3] = {{2, 1, 5}, {3, 3, 7}};
    int *p1[2] = {a[0], a[1]};
    int c3[2] = {3, 3};
    CHECK_EQ_INT(carPooling(p1, 2, c3, 4), 0);
    CHECK_EQ_INT(carPooling(p1, 2, c3, 5), 1);

    int b[3][3] = {{2, 1, 5}, {3, 5, 7}};
    int *p2[3] = {b[0], b[1], b[2]};
    CHECK_EQ_INT(carPooling(p2, 2, c3, 3), 1);

    int d[3][3] = {{3, 2, 7}, {3, 7, 9}, {8, 3, 9}};
    int *p3[3] = {d[0], d[1], d[2]};
    CHECK_EQ_INT(carPooling(p3, 3, c3, 11), 1);
    puts("1094. Car Pooling: OK");
    return 0;
}