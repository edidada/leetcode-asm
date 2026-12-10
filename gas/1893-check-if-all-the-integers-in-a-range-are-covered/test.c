#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool isCovered(int **ranges, int rangesSize, int *rangesColSize, int left,
               int right);

int main(void)
{
    int a1[] = {1, 2};
    int a2[] = {3, 4};
    int a3[] = {5, 6};
    int *ranges1[] = {a1, a2, a3};
    int cols1[] = {2, 2, 2};
    CHECK(isCovered(ranges1, 3, cols1, 1, 6));

    int b1[] = {1, 10};
    int b2[] = {10, 20};
    int *ranges2[] = {b1, b2};
    int cols2[] = {2, 2};
    CHECK(isCovered(ranges2, 2, cols2, 1, 20));

    int c1[] = {1, 2};
    int c2[] = {3, 4};
    int c3[] = {5, 6};
    int *ranges3[] = {c1, c2, c3};
    int cols3[] = {2, 2, 2};
    CHECK(!isCovered(ranges3, 3, cols3, 1, 7));

    int d1[] = {1, 50};
    int *ranges4[] = {d1};
    int cols4[] = {2};
    CHECK(isCovered(ranges4, 1, cols4, 1, 50));

    int e1[] = {2, 4};
    int e2[] = {5, 7};
    int *ranges5[] = {e1, e2};
    int cols5[] = {2, 2};
    CHECK(!isCovered(ranges5, 2, cols5, 1, 7));

    int f1[] = {1, 1};
    int *ranges6[] = {f1};
    int cols6[] = {2};
    CHECK(isCovered(ranges6, 1, cols6, 1, 1));

    int g1[] = {1, 3};
    int g2[] = {2, 5};
    int *ranges7[] = {g1, g2};
    int cols7[] = {2, 2};
    CHECK(isCovered(ranges7, 2, cols7, 2, 5));

    int h1[] = {1, 2};
    int h2[] = {4, 5};
    int *ranges8[] = {h1, h2};
    int cols8[] = {2, 2};
    CHECK(!isCovered(ranges8, 2, cols8, 1, 5));

    int i1[] = {10, 20};
    int *ranges9[] = {i1};
    int cols9[] = {2};
    CHECK(isCovered(ranges9, 1, cols9, 10, 20));

    puts("1893. Check if All the Integers in a Range Are Covered: OK");
    return 0;
}
