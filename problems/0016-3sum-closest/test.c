#include "test_util.h"

int threeSumClosest(int *nums, int numsSize, int target);

static int abs_i(int v) { return v < 0 ? -v : v; }

int main(void)
{
    int a1[] = {-1, 2, 1, -4};
    CHECK_EQ_INT(threeSumClosest(a1, 4, 1), 2);
    int a2[] = {0, 0, 0};
    CHECK_EQ_INT(threeSumClosest(a2, 3, 1), 0);
    int a3[] = {1, 1, 1, 0};
    CHECK_EQ_INT(threeSumClosest(a3, 4, 100), 3);
    int a4[] = {4, 0, 5, -5, 3, 3, 0, -4, -5};
    CHECK_EQ_INT(threeSumClosest(a4, 9, -2), -2);

    /* 随机对拍：只验证「最小差值」这一唯一判定标准 */
    unsigned seed = 20261212u;
    for (int it = 0; it < 400; it++) {
        int n = 3 + (int)(seed % 6);
        int a[8];
        for (int i = 0; i < n; i++) {
            seed = seed * 1103515245u + 12345u;
            a[i] = (int)(seed >> 20) % 41 - 20;
        }
        seed = seed * 1103515245u + 12345u;
        int target = (int)(seed >> 20) % 41 - 20;

        int bestd = 1 << 30;
        for (int i = 0; i < n; i++) {
            for (int j = i + 1; j < n; j++) {
                for (int k = j + 1; k < n; k++) {
                    int d = abs_i(a[i] + a[j] + a[k] - target);
                    if (d < bestd) {
                        bestd = d;
                    }
                }
            }
        }
        int got = threeSumClosest(a, n, target);
        if (abs_i(got - target) != bestd) {
            fprintf(stderr, "FAIL random it=%d: diff %d, expected %d\n", it,
                    abs_i(got - target), bestd);
            exit(EXIT_FAILURE);
        }
    }

    puts("16. 3Sum Closest: OK");
    return 0;
}
