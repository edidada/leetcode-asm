#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int a1[] = {1, 2, 3, 4, 5};
    int n1 = 0;
    int *r1 = findClosestElements(a1, 5, 4, 3, &n1);
    CHECK_EQ_INT(n1, 4);
    CHECK_INT_ARRAY(r1, n1, ((int[]){1, 2, 3, 4}), 4);

    int a2[] = {1, 2, 3, 4, 5};
    int n2 = 0;
    int *r2 = findClosestElements(a2, 5, 4, -1, &n2);
    CHECK_EQ_INT(n2, 4);
    CHECK_INT_ARRAY(r2, n2, ((int[]){1, 2, 3, 4}), 4);

    int a3[] = {1, 1, 1, 10, 10, 10};
    int n3 = 0;
    int *r3 = findClosestElements(a3, 6, 1, 9, &n3);
    CHECK_EQ_INT(n3, 1);
    CHECK_EQ_INT(r3[0], 10);
    puts("658. Find K Closest Elements: OK");
    return 0;
}