#include <stdbool.h>
#include "test_util.h"

int minimumIndex(int *capacity, int capacitySize, int itemSize);

int main(void)
{
    int a[] = {2, 2, 3, 1};
    CHECK_EQ_INT(minimumIndex(a, 4, 2), 0);
    int b[] = {1, 5, 2, 3};
    CHECK_EQ_INT(minimumIndex(b, 4, 2), 2);
    int c[] = {1, 1, 1};
    CHECK_EQ_INT(minimumIndex(c, 3, 2), -1);
    int d[] = {10, 20, 30};
    CHECK_EQ_INT(minimumIndex(d, 3, 5), 0);
    int e[] = {4, 3, 4, 3};
    CHECK_EQ_INT(minimumIndex(e, 4, 3), 1);

    puts("3861. Minimum Capacity Box: OK");
    return 0;
}