#include "test_util.h"

int *minDifference(int n, int k, int *returnSize);

int main(void)
{
    int n1 = 0;
    int *r1 = minDifference(100, 2, &n1);
    long long p1 = 1;
    int mn1 = r1[0], mx1 = r1[0];
    CHECK_EQ_INT(n1, 2);
    for (int i = 0; i < n1; ++i) {
        p1 *= r1[i];
        if (r1[i] < mn1) mn1 = r1[i];
        if (r1[i] > mx1) mx1 = r1[i];
    }
    CHECK_EQ_INT(p1, 100);
    CHECK_EQ_INT(mx1 - mn1, 0);

    int n2 = 0;
    int *r2 = minDifference(44, 3, &n2);
    long long p2 = 1;
    int mn2 = r2[0], mx2 = r2[0];
    CHECK_EQ_INT(n2, 3);
    for (int i = 0; i < n2; ++i) {
        p2 *= r2[i];
        if (r2[i] < mn2) mn2 = r2[i];
        if (r2[i] > mx2) mx2 = r2[i];
    }
    CHECK_EQ_INT(p2, 44);
    CHECK_EQ_INT(mx2 - mn2, 9);

    int n3 = 0;
    int *r3 = minDifference(12, 3, &n3);
    long long p3 = 1;
    int mn3 = r3[0], mx3 = r3[0];
    CHECK_EQ_INT(n3, 3);
    for (int i = 0; i < n3; ++i) {
        p3 *= r3[i];
        if (r3[i] < mn3) mn3 = r3[i];
        if (r3[i] > mx3) mx3 = r3[i];
    }
    CHECK_EQ_INT(p3, 12);
    CHECK_EQ_INT(mx3 - mn3, 1);

    int n4 = 0;
    int *r4 = minDifference(16, 4, &n4);
    long long p4 = 1;
    int mn4 = r4[0], mx4 = r4[0];
    CHECK_EQ_INT(n4, 4);
    for (int i = 0; i < n4; ++i) {
        p4 *= r4[i];
        if (r4[i] < mn4) mn4 = r4[i];
        if (r4[i] > mx4) mx4 = r4[i];
    }
    CHECK_EQ_INT(p4, 16);
    CHECK_EQ_INT(mx4 - mn4, 0);

    puts("3669. Balanced K-Factor Decomposition: OK");
    return 0;
}
