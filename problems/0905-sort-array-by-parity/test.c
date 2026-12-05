#include "leetcode.h"
#include "test_util.h"

static int is_parity_sorted(int *a, int n)
{
    int seen_odd = 0;
    for (int i = 0; i < n; ++i) {
        if (a[i] & 1) {
            seen_odd = 1;
        } else if (seen_odd) {
            return 0;
        }
    }
    return 1;
}

int main(void)
{
    int a1[] = {3, 1, 2, 4};
    int rs = -1;
    int *r = sortArrayByParity(a1, 4, &rs);
    CHECK_EQ_INT(rs, 4);
    CHECK(is_parity_sorted(r, 4));

    int a2[] = {0};
    r = sortArrayByParity(a2, 1, &rs);
    CHECK(is_parity_sorted(r, 1));

    int a3[] = {1, 3, 5};
    r = sortArrayByParity(a3, 3, &rs);
    CHECK(is_parity_sorted(r, 3));

    int a4[] = {2, 4, 6};
    r = sortArrayByParity(a4, 3, &rs);
    CHECK(is_parity_sorted(r, 3));

    int a5[] = {1, 0, 1, 0};
    r = sortArrayByParity(a5, 4, &rs);
    CHECK(is_parity_sorted(r, 4));

    puts("905. Sort Array By Parity: OK");
    return 0;
}
