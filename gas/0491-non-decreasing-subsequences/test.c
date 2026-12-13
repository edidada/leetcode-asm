#include "leetcode.h"
#include "test_util.h"

static int has_row(int **r, int *cs, int rs, const int *v, int n)
{
    for (int i = 0; i < rs; i++) {
        if (cs[i] != n) {
            continue;
        }
        int ok = 1;
        for (int j = 0; j < n; j++) {
            if (r[i][j] != v[j]) {
                ok = 0;
                break;
            }
        }
        if (ok) {
            return 1;
        }
    }
    return 0;
}

int main(void)
{
    int a[] = {4, 6, 7, 7};
    int rs = 0;
    int *cs = NULL;
    int **r = findSubsequences(a, 4, &rs, &cs);
    CHECK_EQ_INT(rs, 8);
    int e1[] = {4, 6};
    int e2[] = {4, 6, 7};
    int e3[] = {4, 6, 7, 7};
    int e4[] = {4, 7};
    int e5[] = {4, 7, 7};
    int e6[] = {6, 7};
    int e7[] = {6, 7, 7};
    int e8[] = {7, 7};
    CHECK(has_row(r, cs, rs, e1, 2));
    CHECK(has_row(r, cs, rs, e2, 3));
    CHECK(has_row(r, cs, rs, e3, 4));
    CHECK(has_row(r, cs, rs, e4, 2));
    CHECK(has_row(r, cs, rs, e5, 3));
    CHECK(has_row(r, cs, rs, e6, 2));
    CHECK(has_row(r, cs, rs, e7, 3));
    CHECK(has_row(r, cs, rs, e8, 2));

    int b[] = {4, 4, 3, 2, 1};
    r = findSubsequences(b, 5, &rs, &cs);
    CHECK_EQ_INT(rs, 1);
    int f1[] = {4, 4};
    CHECK(has_row(r, cs, rs, f1, 2));

    int c[] = {1};
    r = findSubsequences(c, 1, &rs, &cs);
    CHECK_EQ_INT(rs, 0);

    puts("491. Non-decreasing Subsequences: OK");
    return 0;
}
