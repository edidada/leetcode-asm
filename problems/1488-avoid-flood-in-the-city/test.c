#include "test_util.h"

int *avoidFlood(int *rains, int rainsSize, int *returnSize);

int main(void)
{
    int a[] = {1, 2, 3, 4};
    int sz = 0;
    int *o1 = avoidFlood(a, 4, &sz);
    int e1[] = {-1, -1, -1, -1};
    CHECK_EQ_INT(sz, 4);
    CHECK_INT_ARRAY(o1, e1, 4);

    int b[] = {1, 2, 0, 0, 2, 1};
    int *o2 = avoidFlood(b, 6, &sz);
    int e2[] = {-1, -1, 2, 1, -1, -1};
    CHECK_EQ_INT(sz, 6);
    CHECK_INT_ARRAY(o2, e2, 6);

    int c[] = {1, 2, 0, 1, 2};
    int *o3 = avoidFlood(c, 5, &sz);
    CHECK_EQ_INT(sz, 0);
    (void)o3;

    int d[] = {69, 0, 0, 0, 69};
    int *o4 = avoidFlood(d, 5, &sz);
    int e4[] = {-1, 69, 1, 1, -1};
    CHECK_EQ_INT(sz, 5);
    CHECK_INT_ARRAY(o4, e4, 5);

    int e[] = {1, 0, 2, 0, 1};
    int *o5 = avoidFlood(e, 5, &sz);
    int e5[] = {-1, 1, -1, 1, -1};
    CHECK_EQ_INT(sz, 5);
    CHECK_INT_ARRAY(o5, e5, 5);

    puts("1488. Avoid Flood in The City: OK");
    return 0;
}
