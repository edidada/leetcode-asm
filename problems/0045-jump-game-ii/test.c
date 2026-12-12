#include "test_util.h"

int jump(int *nums, int numsSize);

static int brute(const int *a, int n)
{
    if (n <= 1) {
        return 0;
    }
    int dist[1000];
    for (int i = 0; i < n; i++) {
        dist[i] = 1 << 30;
    }
    dist[0] = 0;
    for (int i = 0; i < n; i++) {
        if (dist[i] == 1 << 30) {
            continue;
        }
        int far = i + a[i];
        if (far > n - 1) {
            far = n - 1;
        }
        for (int j = i + 1; j <= far; j++) {
            if (dist[i] + 1 < dist[j]) {
                dist[j] = dist[i] + 1;
            }
        }
    }
    return dist[n - 1];
}

int main(void)
{
    int a1[] = {2, 3, 1, 1, 4};
    CHECK_EQ_INT(jump(a1, 5), 2);
    int a2[] = {2, 3, 0, 1, 4};
    CHECK_EQ_INT(jump(a2, 5), 2);
    int a3[] = {0};
    CHECK_EQ_INT(jump(a3, 1), 0);
    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(jump(a4, 3), 2);
    int a5[] = {1, 2};
    CHECK_EQ_INT(jump(a5, 2), 1);
    int a6[] = {5, 1, 1, 1, 1, 1, 1};
    CHECK_EQ_INT(jump(a6, 7), 2);
    int a7[] = {1, 1, 1, 1};
    CHECK_EQ_INT(jump(a7, 4), 3);

    unsigned seed = 42u;
    for (int it = 0; it < 500; it++) {
        seed = seed * 1103515245u + 12345u;
        int n = 1 + (int)((seed >> 16) % 40);
        int a[64];
        for (int i = 0; i < n; i++) {
            seed = seed * 1103515245u + 12345u;
            a[i] = (int)((seed >> 16) % 6);
        }
        /* 保证可达：把每个位置至少给到 1（最后一位除外） */
        for (int i = 0; i < n - 1; i++) {
            if (a[i] == 0) {
                a[i] = 1;
            }
        }
        CHECK_EQ_INT(jump(a, n), brute(a, n));
    }

    puts("45. Jump Game II: OK");
    return 0;
}
