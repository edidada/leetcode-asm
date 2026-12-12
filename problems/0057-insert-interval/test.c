#include "test_util.h"

int **insert(int **intervals, int intervalsSize, int *intervalsColSize,
             int *newInterval, int newIntervalSize, int *returnSize, int **returnColumnSizes);

static void check_case(int (*in)[2], int n, int *ni, int (*expect)[2], int en)
{
    int **iv = (int **)malloc(sizeof(int *) * (size_t)(n > 0 ? n : 1));
    int cols[100];
    for (int i = 0; i < n; i++) {
        iv[i] = in[i];
        cols[i] = 2;
    }
    int size = -1;
    int *rcols = NULL;
    int **got = insert(iv, n, cols, ni, 2, &size, &rcols);

    CHECK_EQ_INT(size, en);
    for (int i = 0; i < size; i++) {
        CHECK_EQ_INT(rcols[i], 2);
        CHECK_INT_ARRAY(got[i], expect[i], 2);
    }
    free(iv);
}

int main(void)
{
    {
        int in[][2] = {{1, 3}, {6, 9}};
        int ni[] = {2, 5};
        int ex[][2] = {{1, 5}, {6, 9}};
        check_case(in, 2, ni, ex, 2);
    }
    {
        int in[][2] = {{1, 2}, {3, 5}, {6, 7}, {8, 10}, {12, 16}};
        int ni[] = {4, 8};
        int ex[][2] = {{1, 2}, {3, 10}, {12, 16}};
        check_case(in, 5, ni, ex, 3);
    }
    {
        int ni[] = {5, 7};
        int ex[][2] = {{5, 7}};
        check_case(NULL, 0, ni, ex, 1);
    }
    {
        int in[][2] = {{1, 5}};
        int ni[] = {2, 3};
        int ex[][2] = {{1, 5}};
        check_case(in, 1, ni, ex, 1);
    }
    {
        int in[][2] = {{1, 5}};
        int ni[] = {6, 8};
        int ex[][2] = {{1, 5}, {6, 8}};
        check_case(in, 1, ni, ex, 2);
    }
    {
        int in[][2] = {{1, 2}, {3, 4}};
        int ni[] = {5, 6};
        int ex[][2] = {{1, 2}, {3, 4}, {5, 6}};
        check_case(in, 2, ni, ex, 3);
    }

    puts("57. Insert Interval: OK");
    return 0;
}
