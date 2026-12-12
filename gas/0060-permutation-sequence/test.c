#include "test_util.h"

char *getPermutation(int n, int k);

static void next_perm(int *a, int n)
{
    int i = n - 2;
    while (i >= 0 && a[i] >= a[i + 1]) {
        i--;
    }
    if (i < 0) {
        return;
    }
    int j = n - 1;
    while (a[j] <= a[i]) {
        j--;
    }
    int t = a[i];
    a[i] = a[j];
    a[j] = t;
    for (int l = i + 1, r = n - 1; l < r; l++, r--) {
        t = a[l];
        a[l] = a[r];
        a[r] = t;
    }
}

static void check_case(int n, int k)
{
    int a[10];
    for (int i = 0; i < n; i++) {
        a[i] = i + 1;
    }
    for (int t = 1; t < k; t++) {
        next_perm(a, n);
    }
    char expect[12];
    for (int i = 0; i < n; i++) {
        expect[i] = (char)('0' + a[i]);
    }
    expect[n] = '\0';

    char *got = getPermutation(n, k);
    CHECK_STR_EQ(got, expect);
    free(got);
}

int main(void)
{
    check_case(3, 1);
    check_case(3, 2);
    check_case(3, 6);
    check_case(1, 1);
    check_case(4, 9);
    check_case(5, 100);
    check_case(6, 720);
    check_case(7, 3000);
    check_case(9, 1);
    check_case(9, 362880);
    check_case(9, 123456);

    puts("60. Permutation Sequence: OK");
    return 0;
}
