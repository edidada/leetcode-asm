#include "test_util.h"

struct MountainArray {
    int len;
    int *data;
    int (*get)(struct MountainArray *, int);
    int (*length)(struct MountainArray *);
};

int findInMountainArray(int target, struct MountainArray *arr);

static int mget(struct MountainArray *a, int i) { return a->data[i]; }
static int mlen(struct MountainArray *a) { return a->len; }

static int ask(int *data, int n, int target)
{
    struct MountainArray m;
    m.len = n;
    m.data = data;
    m.get = mget;
    m.length = mlen;
    return findInMountainArray(target, &m);
}

int main(void)
{
    int a[7] = {1, 2, 3, 4, 5, 3, 1};
    CHECK_EQ_INT(ask(a, 7, 3), 2);
    CHECK_EQ_INT(ask(a, 7, 1), 0);
    CHECK_EQ_INT(ask(a, 7, 5), 4);
    CHECK_EQ_INT(ask(a, 7, 6), -1);

    int b[6] = {0, 1, 2, 4, 2, 1};
    CHECK_EQ_INT(ask(b, 6, 3), -1);
    CHECK_EQ_INT(ask(b, 6, 4), 3);
    CHECK_EQ_INT(ask(b, 6, 0), 0);
    puts("1095. Find in Mountain Array: OK");
    return 0;
}