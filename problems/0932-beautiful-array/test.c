#include "test_util.h"

int *beautifulArray(int n, int *returnSize);

static int check(int *a, int n)
{
    for (int i = 0; i < n; i++)
        for (int j = i + 1; j < n; j++)
            for (int k = j + 1; k < n; k++)
                if (a[i] + a[k] == 2 * a[j]) return 0;
    /* 必须是 1..n 的排列 */
    int seen[101] = {0};
    for (int i = 0; i < n; i++) {
        if (a[i] < 1 || a[i] > n || seen[a[i]]) return 0;
        seen[a[i]] = 1;
    }
    return 1;
}

int main(void)
{
    int n = 0;
    for (int k = 1; k <= 6; k++) {
        int *r = beautifulArray(k, &n);
        CHECK_EQ_INT(n, k);
        CHECK_EQ_INT(check(r, k), 1);
    }
    int n2 = 0;
    int *r2 = beautifulArray(9, &n2);
    CHECK_EQ_INT(check(r2, 9), 1);
    puts("932. Beautiful Array: OK");
    return 0;
}