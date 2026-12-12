#include "leetcode.h"
#include "test_util.h"
#include <stdlib.h>
#include <string.h>

struct TreeNode **generateTrees(int n, int *returnSize);

static void inorder(struct TreeNode *r, int *out, int *n)
{
    if (!r) {
        return;
    }
    inorder(r->left, out, n);
    out[(*n)++] = r->val;
    inorder(r->right, out, n);
}

static void serial(struct TreeNode *r, char *buf, int *len)
{
    if (!r) {
        buf[(*len)++] = '#';
        return;
    }
    buf[(*len)++] = (char)('0' + r->val);
    buf[(*len)++] = '(';
    serial(r->left, buf, len);
    serial(r->right, buf, len);
    buf[(*len)++] = ')';
}

static int catalan(int n)
{
    int c[16];
    c[0] = 1;
    for (int i = 1; i <= n; i++) {
        c[i] = 0;
        for (int j = 0; j < i; j++) {
            c[i] += c[j] * c[i - 1 - j];
        }
    }
    return c[n];
}

int main(void)
{
    for (int n = 1; n <= 5; n++) {
        int rc = -1;
        struct TreeNode **trees = generateTrees(n, &rc);
        CHECK_EQ_INT(rc, catalan(n));

        char seen[256][64];
        int sn = 0;
        for (int i = 0; i < rc; i++) {
            int vals[16];
            int vn = 0;
            inorder(trees[i], vals, &vn);
            CHECK_EQ_INT(vn, n);
            for (int k = 0; k < n && k < vn; k++) {
                CHECK_EQ_INT(vals[k], k + 1);
            }
            char buf[64];
            int len = 0;
            serial(trees[i], buf, &len);
            buf[len] = 0;
            for (int j = 0; j < sn; j++) {
                CHECK_EQ_INT(strcmp(seen[j], buf) != 0, 1);
            }
            if (sn < 256) {
                strcpy(seen[sn], buf);
                sn++;
            }
        }
        CHECK_EQ_INT(sn, catalan(n));
    }

    int rc = -1;
    struct TreeNode **none = generateTrees(0, &rc);
    CHECK_EQ_INT(rc, 0);
    CHECK(none != NULL);

    puts("95. Unique Binary Search Trees II: OK");
    return 0;
}
