#include <stdio.h>
#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

static NestedInteger *mk_int(int v)
{
    NestedInteger *x = calloc(1, sizeof(*x));
    x->isInteger = 1;
    x->value = v;
    return x;
}

/* 用 NULL 结尾的可变参数构造列表 */
static NestedInteger *mk_list(NestedInteger **items, int n)
{
    NestedInteger *x = calloc(1, sizeof(*x));
    x->isInteger = 0;
    x->size = n;
    x->list = malloc(sizeof(NestedInteger *) * (n > 0 ? n : 1));
    for (int i = 0; i < n; i++)
        x->list[i] = items[i];
    return x;
}

int main(void)
{
    /* [[1,1],2,[1,1]] -> 1,1,2,1,1 */
    NestedInteger *a1[2] = {mk_int(1), mk_int(1)};
    NestedInteger *a2[2] = {mk_int(1), mk_int(1)};
    NestedInteger *top1[3] = {mk_list(a1, 2), mk_int(2), mk_list(a2, 2)};
    NestedIterator *it = nestedIteratorCreate(top1, 3);
    int exp1[5] = {1, 1, 2, 1, 1};
    for (int i = 0; i < 5; i++) {
        CHECK_EQ_INT(nestedIteratorHasNext(it), 1);
        CHECK_EQ_INT(nestedIteratorNext(it), exp1[i]);
    }
    CHECK_EQ_INT(nestedIteratorHasNext(it), 0);

    /* [1,[4,[6]]] -> 1,4,6 */
    NestedInteger *lvl3[1] = {mk_int(6)};
    NestedInteger *lvl3l = mk_list(lvl3, 1);
    NestedInteger *lvl2[2] = {mk_int(4), lvl3l};
    NestedInteger *lvl2l = mk_list(lvl2, 2);
    NestedInteger *top2[2] = {mk_int(1), lvl2l};
    NestedIterator *it2 = nestedIteratorCreate(top2, 2);
    int exp2[3] = {1, 4, 6};
    for (int i = 0; i < 3; i++) {
        CHECK_EQ_INT(nestedIteratorHasNext(it2), 1);
        CHECK_EQ_INT(nestedIteratorNext(it2), exp2[i]);
    }
    CHECK_EQ_INT(nestedIteratorHasNext(it2), 0);
    /* 空列表 */
    NestedIterator *it3 = nestedIteratorCreate(NULL, 0);
    CHECK_EQ_INT(nestedIteratorHasNext(it3), 0);

    /* [[]] 仅含空子列表 */
    NestedInteger *empty = mk_list(NULL, 0);
    NestedInteger *top3[1] = {empty};
    NestedIterator *it4 = nestedIteratorCreate(top3, 1);
    CHECK_EQ_INT(nestedIteratorHasNext(it4), 0);

    /* [0,-5,[]] -> 0,-5 */
    NestedInteger *top4[3] = {mk_int(0), mk_int(-5), mk_list(NULL, 0)};
    NestedIterator *it5 = nestedIteratorCreate(top4, 3);
    CHECK_EQ_INT(nestedIteratorHasNext(it5), 1);
    CHECK_EQ_INT(nestedIteratorNext(it5), 0);
    CHECK_EQ_INT(nestedIteratorNext(it5), -5);
    CHECK_EQ_INT(nestedIteratorHasNext(it5), 0);

    puts("341. Flatten Nested List Iterator: OK");
    return 0;
}