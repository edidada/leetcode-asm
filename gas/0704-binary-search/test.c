#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {-1, 0, 3, 5, 9, 12};
    CHECK_EQ_INT(search(a1, 6, 9), 4);
    CHECK_EQ_INT(search(a1, 6, 2), -1);
    CHECK_EQ_INT(search(a1, 6, -1), 0);
    CHECK_EQ_INT(search(a1, 6, 12), 5);

    int a2[] = {5};
    CHECK_EQ_INT(search(a2, 1, 5), 0);
    CHECK_EQ_INT(search(a2, 1, 4), -1);

    int a3[] = {1, 2, 3, 4, 5, 6, 7, 8};
    for (int i = 0; i < 8; ++i) {
        CHECK_EQ_INT(search(a3, 8, i + 1), i);
    }
    CHECK_EQ_INT(search(a3, 8, 0), -1);
    CHECK_EQ_INT(search(a3, 8, 9), -1);

    puts("704. Binary Search: OK");
    return 0;
}
