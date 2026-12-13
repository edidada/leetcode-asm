#include "leetcode.h"
#include "test_util.h"

int maxPoints(int **points, int pointsSize, int *pointsColSize);

int main(void)
{
    int p1[] = {1, 1}, p2[] = {2, 2}, p3[] = {3, 3};
    int *a[] = {p1, p2, p3};
    int ca = 2;
    CHECK_EQ_INT(maxPoints(a, 3, &ca), 3);

    int q1[] = {1, 1}, q2[] = {3, 2}, q3[] = {5, 3};
    int q4[] = {4, 1}, q5[] = {2, 3}, q6[] = {1, 4};
    int *b[] = {q1, q2, q3, q4, q5, q6};
    int cb = 2;
    CHECK_EQ_INT(maxPoints(b, 6, &cb), 4);

    int r1[] = {1, 1};
    int *c[] = {r1};
    int cc = 2;
    CHECK_EQ_INT(maxPoints(c, 1, &cc), 1);

    int s1[] = {0, 0}, s2[] = {0, 0};
    int *d[] = {s1, s2};
    int cd = 2;
    CHECK_EQ_INT(maxPoints(d, 2, &cd), 2);

    puts("149. Max Points on a Line: OK");
    return 0;
}