#include "leetcode.h"
#include "test_util.h"

static struct TreeNode pool[32];
static int used;

static struct TreeNode *mk(int v)
{
    struct TreeNode *n = &pool[used++];
    n->val = v;
    n->left = n->right = NULL;
    return n;
}

static int has(const int *a, int n, int v)
{
    for (int i = 0; i < n; i++) {
        if (a[i] == v) {
            return 1;
        }
    }
    return 0;
}

int main(void)
{
    struct TreeNode *r1 = mk(5);
    r1->left = mk(2);
    r1->right = mk(-3);
    int rs = 0;
    int *r = findFrequentTreeSum(r1, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK(has(r, rs, 2) && has(r, rs, -3) && has(r, rs, 4));

    used = 0;
    struct TreeNode *r2 = mk(5);
    r2->left = mk(2);
    r2->right = mk(-5);
    r = findFrequentTreeSum(r2, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_EQ_INT(r[0], 2);

    puts("508. Most Frequent Subtree Sum: OK");
    return 0;
}
