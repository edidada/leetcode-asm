#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    char l0[] = "0:start:0";
    char l1[] = "1:start:2";
    char l2[] = "1:end:5";
    char l3[] = "0:end:6";
    char *logs1[] = {l0, l1, l2, l3};
    int n1 = 0;
    int *r1 = exclusiveTime(2, logs1, 4, &n1);
    CHECK_EQ_INT(n1, 2);
    CHECK_EQ_INT(r1[0], 3);
    CHECK_EQ_INT(r1[1], 4);

    char m0[] = "0:start:0";
    char m1[] = "0:start:2";
    char m2[] = "0:end:5";
    char m3[] = "0:end:6";
    char *logs2[] = {m0, m1, m2, m3};
    int n2 = 0;
    int *r2 = exclusiveTime(1, logs2, 4, &n2);
    CHECK_EQ_INT(n2, 1);
    CHECK_EQ_INT(r2[0], 7);

    puts("636. Exclusive Time of Functions: OK");
    return 0;
}