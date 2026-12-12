#include "leetcode.h"
#include "test_util.h"

struct Node *connect(struct Node *root);

int main(void)
{
    struct Node n1 = {1, NULL, NULL, NULL};
    struct Node n2 = {2, NULL, NULL, NULL};
    struct Node n3 = {3, NULL, NULL, NULL};
    struct Node n4 = {4, NULL, NULL, NULL};
    struct Node n5 = {5, NULL, NULL, NULL};
    struct Node n6 = {6, NULL, NULL, NULL};
    struct Node n7 = {7, NULL, NULL, NULL};
    n1.left = &n2;
    n1.right = &n3;
    n2.left = &n4;
    n2.right = &n5;
    n3.left = &n6;
    n3.right = &n7;

    struct Node *r = connect(&n1);
    CHECK(r == &n1);
    CHECK(n1.next == NULL);
    CHECK(n2.next == &n3);
    CHECK(n3.next == NULL);
    CHECK(n4.next == &n5);
    CHECK(n5.next == &n6);
    CHECK(n6.next == &n7);
    CHECK(n7.next == NULL);

    CHECK(connect(NULL) == NULL);

    struct Node s = {9, NULL, NULL, NULL};
    CHECK(connect(&s) == &s);
    CHECK(s.next == NULL);

    puts("116. Populating Next Right Pointers in Each Node: OK");
    return 0;
}
