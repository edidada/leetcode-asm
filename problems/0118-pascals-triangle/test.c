#include "test_util.h"

int **generate(int numRows, int *returnSize, int **returnColumnSizes);

static void check_case(int rows, int **expect, int *ecols)
{
    int n = -1;
    int *cols = NULL;
    int **got = generate(rows, &n, &cols);
    CHECK_EQ_INT(n, rows);
    for (int i = 0; i < rows; i++) {
        CHECK_EQ_INT(cols[i], i + 1);
        CHECK_EQ_INT(cols[i], ecols[i]);
        CHECK_INT_ARRAY(got[i], expect[i], ecols[i]);
    }
}

int main(void)
{
    {
        int r0[] = {1};
        int r1[] = {1, 1};
        int r2[] = {1, 2, 1};
        int r3[] = {1, 3, 3, 1};
        int r4[] = {1, 4, 6, 4, 1};
        int *e[] = {r0, r1, r2, r3, r4};
        int c[] = {1, 2, 3, 4, 5};
        check_case(5, e, c);
    }
    {
        int r0[] = {1};
        int *e[] = {r0};
        int c[] = {1};
        check_case(1, e, c);
    }

    puts("118. Pascal's Triangle: OK");
    return 0;
}
