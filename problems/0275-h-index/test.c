#include "test_util.h"

int hIndex(int *citations, int n);

int main(void)
{
    int a[] = {3, 0, 6, 1, 5};
    CHECK_EQ_INT(hIndex(a, 5), 3);

    int b[] = {1, 3, 1};
    CHECK_EQ_INT(hIndex(b, 3), 1);

    int c[] = {0};
    CHECK_EQ_INT(hIndex(c, 1), 0);

    int d[] = {100};
    CHECK_EQ_INT(hIndex(d, 1), 1);

    int e[] = {1, 1};
    CHECK_EQ_INT(hIndex(e, 2), 1);

    puts("275. H-Index: OK");
    return 0;
}
