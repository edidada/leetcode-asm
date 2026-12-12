#include "test_util.h"

int largestValsFromLabels(int *values, int vs, int *labels, int ls, int numWanted, int useLimit);

int main(void)
{
    int v1[5] = {5, 4, 3, 2, 1};
    int l1[5] = {1, 1, 2, 2, 3};
    CHECK_EQ_INT(largestValsFromLabels(v1, 5, l1, 5, 3, 1), 9);

    int v2[5] = {5, 4, 3, 2, 1};
    int l2[5] = {1, 3, 3, 3, 2};
    CHECK_EQ_INT(largestValsFromLabels(v2, 5, l2, 5, 3, 2), 12);

    int v3[3] = {9, 8, 8};
    int l3[3] = {0, 0, 0};
    CHECK_EQ_INT(largestValsFromLabels(v3, 3, l3, 3, 3, 1), 9);
    CHECK_EQ_INT(largestValsFromLabels(v3, 3, l3, 3, 1, 5), 9);
    puts("1090. Largest Values From Labels: OK");
    return 0;
}