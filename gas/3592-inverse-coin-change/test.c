#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findCoins(int *numWays, int numWaysSize, int *returnSize);

int main(void)
{
    int a1[] = {0, 1, 0, 2, 0, 3, 0, 4, 0, 5};
    int n1 = 0;
    int *r1 = findCoins(a1, 10, &n1);
    int e1[] = {2, 4, 6};
    CHECK_EQ_INT(n1, 3);
    CHECK_INT_ARRAY(r1, e1, 3);

    int a2[] = {1, 2, 2, 3, 4};
    int n2 = 0;
    int *r2 = findCoins(a2, 5, &n2);
    int e2[] = {1, 2, 5};
    CHECK_EQ_INT(n2, 3);
    CHECK_INT_ARRAY(r2, e2, 3);

    int a3[] = {1, 2, 3, 4, 15};
    int n3 = 0;
    int *r3 = findCoins(a3, 5, &n3);
    CHECK_EQ_INT(n3, 0);

    int a4[] = {0};
    int n4 = 0;
    findCoins(a4, 1, &n4);
    CHECK_EQ_INT(n4, 0);

    int a5[] = {1};
    int n5 = 0;
    int *r5 = findCoins(a5, 1, &n5);
    int e5[] = {1};
    CHECK_EQ_INT(n5, 1);
    CHECK_INT_ARRAY(r5, e5, 1);

    int a6[] = {0, 1};
    int n6 = 0;
    int *r6 = findCoins(a6, 2, &n6);
    int e6[] = {2};
    CHECK_EQ_INT(n6, 1);
    CHECK_INT_ARRAY(r6, e6, 1);

    int a7[] = {1, 1};
    int n7 = 0;
    int *r7 = findCoins(a7, 2, &n7);
    int e7[] = {1};
    CHECK_EQ_INT(n7, 1);
    CHECK_INT_ARRAY(r7, e7, 1);

    int a8[] = {2, 2};
    int n8 = 0;
    findCoins(a8, 2, &n8);
    CHECK_EQ_INT(n8, 0);

    puts("3592. Inverse Coin Change: OK");
    return 0;
}
