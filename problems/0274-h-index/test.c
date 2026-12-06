#include "test_util.h"

int hIndex(int *citations, int citationsSize);

int main(void)
{
    int a1[] = {3, 0, 6, 1, 5};
    CHECK_EQ_INT(hIndex(a1, 5), 3);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(hIndex(a2, 3), 2);

    int a3[] = {0};
    CHECK_EQ_INT(hIndex(a3, 1), 0);

    int a4[] = {100};
    CHECK_EQ_INT(hIndex(a4, 1), 1);

    int a5[] = {1, 1, 1};
    CHECK_EQ_INT(hIndex(a5, 3), 1);

    puts("274. H-Index: OK");
    return 0;
}
