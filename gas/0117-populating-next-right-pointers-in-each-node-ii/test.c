#include "leetcode.h"
#include "test_util.h"

struct Node *connectII(struct Node *root);

int main(void)
{
    struct Node a = {1, NULL, NULL, NULL};
    struct Node b = {2, NULL, NULL, NULL};
    struct Node c = {3, NULL, NULL, NULL};
    struct Node d = {4, NULL, NULL, NULL};
    struct Node e = {5, NULL, NULL, NULL};
    struct Node f = {7, NULL, NULL, NULL};
    a.left = &b;
    a.right = &c;
    b.left = &d;
    b.right = &e;
    c.right = &f;

    struct Node *r = connectII(&a);
    CHECK(r == &a);
    CHECK(a.next == NULL);
    CHECK(b.next == &c);
    CHECK(c.next == NULL);
    CHECK(d.next == &e);
    CHECK(e.next == &f);
    CHECK(f.next == NULL);

    CHECK(connectII(NULL) == NULL);

    struct Node x = {1, NULL, NULL, NULL};
    struct Node y = {2, NULL, NULL, NULL};
    struct Node z = {3, NULL, NULL, NULL};
    x.left = &y;
    y.left = &z;
    connectII(&x);
    CHECK(x.next == NULL);
    CHECK(y.next == NULL);
    CHECK(z.next == NULL);

    struct Node m = {1, NULL, NULL, NULL};
    struct Node n = {2, NULL, NULL, NULL};
    struct Node o = {3, NULL, NULL, NULL};
    m.left = &n;
    m.right = &o;
    connectII(&m);
    CHECK(n.next == &o);
    CHECK(o.next == NULL);

    puts("117. Populating Next Right Pointers in Each Node II: OK");
    return 0;
}
