#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *numberOfAlternatingGroups(int *colors, int colorsSize, int **queries,
                               int queriesSize, int *queriesColSize,
                               int *returnSize);

int main(void)
{
    int colors1[] = {0, 1, 0, 1};
    int q1[] = {1, 2};
    int q2[] = {1, 4};
    int q3[] = {2, 0, 1};
    int q4[] = {1, 2};
    int q5[] = {1, 3};
    int q6[] = {2, 0, 1};
    int q7[] = {1, 4};
    int *g1[] = {q1, q2, q3, q4, q5, q6, q7};
    int s1[] = {2, 2, 3, 2, 2, 3, 2};
    int n1 = 0;
    int *r1 = numberOfAlternatingGroups(colors1, 4, g1, 7, s1, &n1);
    CHECK_EQ_INT(n1, 5);
    int e1[] = {4, 4, 2, 1, 0};
    CHECK_INT_ARRAY(r1, e1, 5);

    int colors2[] = {0, 1, 0, 1, 0};
    int w1[] = {1, 2};
    int w2[] = {1, 5};
    int w3[] = {1, 3};
    int *g2[] = {w1, w2, w3};
    int s2[] = {2, 2, 2};
    int n2 = 0;
    int *r2 = numberOfAlternatingGroups(colors2, 5, g2, 3, s2, &n2);
    CHECK_EQ_INT(n2, 3);
    int e2[] = {4, 1, 3};
    CHECK_INT_ARRAY(r2, e2, 3);

    puts("3245. Alternating Groups III: OK");
    return 0;
}
