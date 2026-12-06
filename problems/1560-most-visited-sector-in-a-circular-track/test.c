#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *mostVisited(int n, int *rounds, int roundsSize, int *returnSize);

int main(void)
{
    int size1 = 0;
    int r1[] = {1, 3, 1, 2};
    int *res1 = mostVisited(4, r1, 4, &size1);
    int e1[] = {1, 2};
    CHECK_EQ_INT(size1, 2);
    CHECK_INT_ARRAY(res1, e1, 2);

    int size2 = 0;
    int r2[] = {2, 1, 2, 1, 2, 1, 2, 1, 2};
    int *res2 = mostVisited(2, r2, 9, &size2);
    int e2[] = {2};
    CHECK_EQ_INT(size2, 1);
    CHECK_INT_ARRAY(res2, e2, 1);

    int size3 = 0;
    int r3[] = {1, 3, 5, 7};
    int *res3 = mostVisited(7, r3, 4, &size3);
    int e3[] = {1, 2, 3, 4, 5, 6, 7};
    CHECK_EQ_INT(size3, 7);
    CHECK_INT_ARRAY(res3, e3, 7);

    int size4 = 0;
    int r4[] = {3, 1};
    int *res4 = mostVisited(3, r4, 2, &size4);
    int e4[] = {1, 3};
    CHECK_EQ_INT(size4, 2);
    CHECK_INT_ARRAY(res4, e4, 2);

    int size5 = 0;
    int r5[] = {2, 4};
    int *res5 = mostVisited(4, r5, 2, &size5);
    int e5[] = {2, 3, 4};
    CHECK_EQ_INT(size5, 3);
    CHECK_INT_ARRAY(res5, e5, 3);

    puts("1560. Most Visited Sector in a Circular Track: OK");
    return 0;
}
