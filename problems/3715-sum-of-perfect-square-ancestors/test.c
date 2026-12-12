#include "test_util.h"

long long sumOfAncestors(int n, int **edges, int edgesSize, int *edgesColSize, int *nums, int numsSize);

int main(void)
{
    int e1[][2] = {{0, 1}, {1, 2}};
    int *ep1[] = {e1[0], e1[1]};
    int c1[] = {2, 2};
    int n1[] = {2, 8, 2};
    CHECK_EQ_INT(sumOfAncestors(3, ep1, 2, c1, n1, 3), 3);

    int e2[][2] = {{0, 1}, {0, 2}};
    int *ep2[] = {e2[0], e2[1]};
    int c2[] = {2, 2};
    int n2[] = {1, 2, 4};
    CHECK_EQ_INT(sumOfAncestors(3, ep2, 2, c2, n2, 3), 1);

    int e3[][2] = {{0, 1}, {0, 2}, {2, 3}};
    int *ep3[] = {e3[0], e3[1], e3[2]};
    int c3[] = {2, 2, 2};
    int n3[] = {1, 2, 8, 4};
    CHECK_EQ_INT(sumOfAncestors(4, ep3, 3, c3, n3, 4), 1);

    int e4[][2] = {{0, 4}, {0, 1}, {1, 2}, {1, 3}};
    int *ep4[] = {e4[0], e4[1], e4[2], e4[3]};
    int c4[] = {2, 2, 2, 2};
    int n4[] = {4, 9, 12, 27, 16};
    CHECK_EQ_INT(sumOfAncestors(5, ep4, 4, c4, n4, 5), 2);

    puts("3715. Sum of Perfect Square Ancestors: OK");
    return 0;
}
