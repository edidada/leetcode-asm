#include <stdio.h>
#include <string.h>
#include "leetcode.h"
#include "test_util.h"

static struct TreeNode *mk(struct TreeNode *n, int val, struct TreeNode *l, struct TreeNode *r) {
    n->val = val;
    n->left = l;
    n->right = r;
    return n;
}

static char *ser(struct TreeNode *r, char *p) {
    if (!r) { *p++ = '#'; *p = 0; return p; }
    p += sprintf(p, "%d,", r->val);
    p = ser(r->left, p);
    p = ser(r->right, p);
    return p;
}

static int in_set(char set[][32], int n, const char *s) {
    for (int i = 0; i < n; i++) if (strcmp(set[i], s) == 0) return 1;
    return 0;
}

static void run(const char *name, struct TreeNode *root, char set[][32], int k) {
    int sz = 0;
    struct TreeNode **got = findDuplicateSubtrees(root, &sz);
    printf("%s: k=%d expect k=%d\n", name, sz, k);
    CHECK_EQ_INT(sz, k);
    char buf[256];
    for (int i = 0; i < sz; i++) {
        ser(got[i], buf);
        if (!in_set(set, k, buf)) { printf("unexpected subtree %s\n", buf); CHECK(0); }
    }
    for (int j = 0; j < k; j++) {
        int hit = 0;
        for (int i = 0; i < sz; i++) { ser(got[i], buf); if (strcmp(buf, set[j]) == 0) hit = 1; }
        if (!hit) { printf("missing subtree %s\n", set[j]); CHECK(0); }
    }
}

int main(void) {
    static struct TreeNode p[16];
    {
        struct TreeNode *a = mk(&p[0], 1, 0, 0), *b = mk(&p[1], 1, 0, 0);
        struct TreeNode *r = mk(&p[2], 2, a, b);
        char s[][32] = {"1,##"};
        run("case1", r, s, 1);
    }
    {
        struct TreeNode *l3 = mk(&p[0], 3, 0, 0);
        struct TreeNode *l2 = mk(&p[1], 2, l3, 0);
        struct TreeNode *r3 = mk(&p[2], 3, 0, 0);
        struct TreeNode *r2 = mk(&p[3], 2, r3, 0);
        struct TreeNode *rt = mk(&p[4], 2, l2, r2);
        char s[][32] = {"3,##", "2,3,###"};
        run("case2", rt, s, 2);
    }
    {
        struct TreeNode *a4 = mk(&p[0], 4, 0, 0);
        struct TreeNode *a2 = mk(&p[1], 2, a4, 0);
        struct TreeNode *b4 = mk(&p[2], 4, 0, 0);
        struct TreeNode *b2 = mk(&p[3], 2, 0, 0);
        struct TreeNode *r3 = mk(&p[4], 3, b2, b4);
        struct TreeNode *rt = mk(&p[5], 1, a2, r3);
        char s[][32] = {"4,##"};
        run("case3", rt, s, 1);
    }
    {
        struct TreeNode *rt = mk(&p[0], 1, 0, 0);
        char s[][32] = {""};
        run("case4", rt, s, 0);
    }
    {
        struct TreeNode *ll = mk(&p[0], 0, 0, 0);
        struct TreeNode *l = mk(&p[1], 0, ll, 0);
        struct TreeNode *rr = mk(&p[2], 0, 0, 0);
        struct TreeNode *r = mk(&p[3], 0, 0, rr);
        struct TreeNode *rt = mk(&p[4], 0, l, r);
        char s[][32] = {"0,##"};
        run("case5", rt, s, 1);
    }
    puts("652. Find Duplicate Subtrees: OK");
    return 0;
}