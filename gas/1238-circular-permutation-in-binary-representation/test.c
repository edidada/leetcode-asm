#include "test_util.h"

int *circularPermutation(int n, int start, int *returnSize);

int main(void)
{
    int n = 0;
    int *r = circularPermutation(2, 3, &n);
    CHECK_EQ_INT(n, 4);
    CHECK_EQ_INT(r[0], 3);
    CHECK_EQ_INT(r[1], 2);
    CHECK_EQ_INT(r[2], 0);
    CHECK_EQ_INT(r[3], 1);

    int m = 0;
    int *q = circularPermutation(3, 2, &m);
    CHECK_EQ_INT(m, 8);
    CHECK_EQ_INT(q[0], 2);
    int seen[8] = {0};
    for (int i = 0; i < m; i++) {
        CHECK(q[i] >= 0 && q[i] < 8);
        CHECK_EQ_INT(seen[q[i]], 0);
        seen[q[i]] = 1;
        int x = q[i] ^ q[(i + 1) % m];
        CHECK((x & (x - 1)) == 0);
    }
    puts("1238. Circular Permutation in Binary Representation: OK");
    return 0;
}