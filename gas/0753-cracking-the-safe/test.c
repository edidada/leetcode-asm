#include <stdbool.h>
#include "test_util.h"

char *crackSafe(int n, int k);

static int valid(const char *s, int n, int k)
{
    int len = (int)strlen(s);
    int expect = 1;
    for (int i = 0; i < n; i++) expect *= k;
    if (len != expect + n - 1) return 0;
    /* 简单校验：不同窗口数应为 k^n */
    int seen[10000];
    memset(seen, 0, sizeof(seen));
    int cnt = 0;
    for (int i = 0; i + n <= len; i++) {
        int v = 0;
        for (int j = 0; j < n; j++) v = v * k + (s[i + j] - '0');
        if (!seen[v]) { seen[v] = 1; cnt++; }
    }
    return cnt == expect;
}

int main(void)
{
    CHECK_STR_EQ(crackSafe(1, 2), "01");
    CHECK_STR_EQ(crackSafe(2, 2), "00110");
    CHECK_STR_EQ(crackSafe(1, 1), "0");
    CHECK_STR_EQ(crackSafe(1, 3), "012");
    if (!valid(crackSafe(2, 3), 2, 3)) { printf("FAIL 753 validity n=2 k=3\n"); return 1; }
    if (!valid(crackSafe(3, 2), 3, 2)) { printf("FAIL 753 validity n=3 k=2\n"); return 1; }
    puts("753. Cracking the Safe: OK");
    return 0;
}