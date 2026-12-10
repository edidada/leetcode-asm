#include <stdbool.h>
#include "test_util.h"

bool possibleBipartition(int n, int **dislikes, int dislikesSize, int *dislikesColSize);

int main(void)
{
    int d0[2] = {1, 2}, d1[2] = {1, 3}, d2[2] = {2, 4};
    int *ds[3] = {d0, d1, d2};
    int cs[1] = {2};
    CHECK_EQ_INT(possibleBipartition(4, ds, 3, cs), 1);

    int e0[2] = {1, 2}, e1[2] = {1, 3}, e2[2] = {2, 3};
    int *es[3] = {e0, e1, e2};
    CHECK_EQ_INT(possibleBipartition(3, es, 3, cs), 0);

    CHECK_EQ_INT(possibleBipartition(5, NULL, 0, cs), 1);

    int f0[2] = {1, 2}, f1[2] = {2, 3}, f2[2] = {3, 4}, f3[2] = {4, 5}, f4[2] = {5, 1};
    int *fs[5] = {f0, f1, f2, f3, f4};
    CHECK_EQ_INT(possibleBipartition(5, fs, 5, cs), 0);
    puts("886. Possible Bipartition: OK");
    return 0;
}