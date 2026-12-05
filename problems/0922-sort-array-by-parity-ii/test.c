#include "leetcode.h"
#include "test_util.h"

static int check_parity(int *a, int n)
{
    for (int i = 0; i < n; ++i) {
        if ((a[i] & 1) != (i & 1)) {
            return 0;
        }
    }
    return 1;
}

int main(void)
{
    int a1[] = {4, 2, 5, 7};
    int rs = -1;
    int *r = sortArrayByParityII(a1, 4, &rs);
    CHECK_EQ_INT(rs, 4);
    CHECK(check_parity(r, 4));

    int a2[] = {2, 3};
    r = sortArrayByParityII(a2, 2, &rs);
    CHECK(check_parity(r, 2));

    int a3[] = {2, 3, 1, 1, 4, 0, 0, 4, 3, 3};
    r = sortArrayByParityII(a3, 10, &rs);
    CHECK(check_parity(r, 10));

    int a4[] = {0};
    r = sortArrayByParityII(a4, 1, &rs);
    CHECK(check_parity(r, 1));

    puts("922. Sort Array By Parity II: OK");
    return 0;
}
