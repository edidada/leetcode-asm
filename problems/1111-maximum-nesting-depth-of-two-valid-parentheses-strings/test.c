#include "test_util.h"

int *maxDepthAfterSplit(char *seq, int *returnSize);

static void chk(char *seq)
{
    int n = 0;
    while (seq[n])
        ++n;
    int sz = 0;
    int *r = maxDepthAfterSplit(seq, &sz);
    CHECK_EQ_INT(sz, n);
    int da = 0, db = 0, ca = 0, cb = 0;
    for (int i = 0; i < n; ++i) {
        CHECK(r[i] == 0 || r[i] == 1);
        if (seq[i] == '(') {
            if (r[i])
                ++db;
            else
                ++da;
            if (db > ca)
                ca = db;
            if (da > cb)
                cb = da;
        } else {
            if (r[i])
                --db;
            else
                --da;
            if (da < 0 || db < 0)
                CHECK(0);
        }
    }
    CHECK_EQ_INT(da, 0);
    CHECK_EQ_INT(db, 0);
    int total = 0, cur = 0;
    for (int i = 0; i < n; ++i) {
        cur += seq[i] == '(' ? 1 : -1;
        if (cur > total)
            total = cur;
    }
    int mx = ca > cb ? ca : cb;
    CHECK_EQ_INT(mx, (total + 1) / 2);
    free(r);
}

int main(void)
{
    chk("(()())");
    chk("()(())()");
    chk("((()))");
    chk("()");
    chk("()()()()");
    puts("1111. Maximum Nesting Depth of Two Valid Parentheses Strings: OK");
    return 0;
}