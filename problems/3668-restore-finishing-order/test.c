#include <stdbool.h>
#include "test_util.h"

int *recoverOrder(int *order, int orderSize, int *friends, int friendsSize, int *returnSize);

int main(void)
{
    int o1[] = {3, 1, 2, 5, 4};
    int f1[] = {1, 3, 4};
    int n1 = 0;
    int *r1 = recoverOrder(o1, 5, f1, 3, &n1);
    int e1[] = {3, 1, 4};
    CHECK_EQ_INT(n1, 3);
    CHECK_INT_ARRAY(r1, e1, 3);

    int o2[] = {1, 4, 5, 3, 2};
    int f2[] = {2, 5};
    int n2 = 0;
    int *r2 = recoverOrder(o2, 5, f2, 2, &n2);
    int e2[] = {5, 2};
    CHECK_EQ_INT(n2, 2);
    CHECK_INT_ARRAY(r2, e2, 2);

    int o3[] = {2, 1};
    int f3[] = {1};
    int n3 = 0;
    int *r3 = recoverOrder(o3, 2, f3, 1, &n3);
    int e3[] = {1};
    CHECK_EQ_INT(n3, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    puts("3668. Restore Finishing Order: OK");
    return 0;
}
