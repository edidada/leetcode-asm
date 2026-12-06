#include "test_util.h"

int *getRow(int rowIndex, int *returnSize);

int main(void)
{
    int size = 0;
    int *row = getRow(3, &size);
    int e3[] = {1, 3, 3, 1};
    CHECK_EQ_INT(size, 4);
    CHECK_INT_ARRAY(row, e3, 4);

    row = getRow(0, &size);
    int e0[] = {1};
    CHECK_EQ_INT(size, 1);
    CHECK_INT_ARRAY(row, e0, 1);

    row = getRow(4, &size);
    int e4[] = {1, 4, 6, 4, 1};
    CHECK_EQ_INT(size, 5);
    CHECK_INT_ARRAY(row, e4, 5);

    row = getRow(1, &size);
    int e1[] = {1, 1};
    CHECK_EQ_INT(size, 2);
    CHECK_INT_ARRAY(row, e1, 2);

    puts("119. Pascal's Triangle II: OK");
    return 0;
}
