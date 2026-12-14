#include <stdio.h>
#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

static struct RandomNode *mk(int v)
{
    struct RandomNode *n = calloc(1, sizeof(struct RandomNode));
    n->val = v;
    return n;
}

int main(void)
{
    struct RandomNode *a = mk(1), *b = mk(2), *c = mk(3);
    a->next = b;
    b->next = c;
    c->next = NULL;
    a->random = c;      /* 1 -> 3 */
    b->random = a;      /* 2 -> 1 */
    c->random = NULL;

    struct RandomNode *cp = copyRandomList(a);
    CHECK(cp != NULL && cp != a);
    CHECK_EQ_INT(cp->val, 1);
    CHECK_EQ_INT(cp->next != NULL && cp->next != b, 1);
    CHECK_EQ_INT(cp->next->val, 2);
    CHECK_EQ_INT(cp->next->next->val, 3);
    CHECK_EQ_INT(cp->next->next->next == NULL, 1);
    CHECK_EQ_INT(cp->random->val, 3);
    CHECK_EQ_INT(cp->next->random->val, 1);
    CHECK_EQ_INT(cp->next->next->random == NULL, 1);
    /* 原链未被破坏 */
    CHECK_EQ_INT(a->next->val, 2);
    CHECK_EQ_INT(a->next->next->val, 3);
    CHECK_EQ_INT(a->random->val, 3);

    struct RandomNode *one = mk(9);
    one->random = one;
    struct RandomNode *oc = copyRandomList(one);
    CHECK_EQ_INT(oc->val, 9);
    CHECK_EQ_INT(oc->random->val, 9);
    CHECK_EQ_INT(oc->random != one, 1);
    CHECK_EQ_INT(oc->next == NULL, 1);

    CHECK_EQ_INT(copyRandomList(NULL) == NULL, 1);

    puts("138. Copy List with Random Pointer: OK");
    return 0;
}
