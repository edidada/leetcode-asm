#include "test_util.h"

int *arrayRankTransform(int *arr, int arrSize, int *returnSize);

int main(void)
{
    int a1[] = {40, 10, 20, 30};
    int size = 0;
    int e1[] = {4, 1, 2, 3};
    int *r = arrayRankTransform(a1, 4, &size);
    CHECK_EQ_INT(size, 4);
    CHECK_INT_ARRAY(r, e1, 4);

    int a2[] = {100, 100, 100};
    int e2[] = {1, 1, 1};
    r = arrayRankTransform(a2, 3, &size);
    CHECK_INT_ARRAY(r, e2, 3);

    int a3[] = {37, 12, 28, 9, 100, 56, 80, 5, 12};
    int e3[] = {5, 3, 4, 2, 8, 6, 7, 1, 3};
    r = arrayRankTransform(a3, 9, &size);
    CHECK_INT_ARRAY(r, e3, 9);

    puts("1331. Rank Transform of an Array: OK");
    return 0;
}
