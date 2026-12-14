#include <stdio.h>
#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

static struct GraphNode *mk(int val)
{
    struct GraphNode *n = calloc(1, sizeof(struct GraphNode));
    n->val = val;
    return n;
}

static void set_neighbors(struct GraphNode *n, int cnt, struct GraphNode **arr)
{
    n->numNeighbors = cnt;
    n->neighbors = malloc(sizeof(struct GraphNode *) * (cnt ? cnt : 1));
    for (int i = 0; i < cnt; i++)
        n->neighbors[i] = arr[i];
}

int main(void)
{
    struct GraphNode *a = mk(1), *b = mk(2), *c = mk(3), *d = mk(4);
    struct GraphNode *na[] = {b, d};
    struct GraphNode *nb[] = {a, c};
    struct GraphNode *nc[] = {b, d};
    struct GraphNode *nd[] = {a, c};
    set_neighbors(a, 2, na);
    set_neighbors(b, 2, nb);
    set_neighbors(c, 2, nc);
    set_neighbors(d, 2, nd);

    struct GraphNode *cp = cloneGraph(a);
    CHECK_EQ_INT(cp != NULL, 1);
    CHECK_EQ_INT(cp != a, 1);

    /* 沿克隆图 BFS，检查 vla / 邻居值 */
    struct GraphNode *q[8];
    int head = 0, tail = 0, seen = 0;
    q[tail++] = cp;
    int seenval[5] = {0};
    while (head < tail) {
        struct GraphNode *o = q[head++];
        if (seenval[o->val])
            continue;
        seenval[o->val] = 1;
        seen++;
        CHECK_EQ_INT(o != a && o != b && o != c && o != d, 1);
        CHECK_EQ_INT(o->numNeighbors, 2);
        for (int i = 0; i < o->numNeighbors; i++)
            q[tail++] = o->neighbors[i];
    }
    CHECK_EQ_INT(seen, 4);
    for (int v = 1; v <= 4; v++)
        CHECK_EQ_INT(seenval[v], 1);

    struct GraphNode *single = mk(7);
    struct GraphNode *sc = cloneGraph(single);
    CHECK_EQ_INT(sc->val, 7);
    CHECK_EQ_INT(sc->numNeighbors, 0);
    CHECK_EQ_INT(cloneGraph(NULL) == NULL, 1);

    puts("133. Clone Graph: OK");
    return 0;
}
