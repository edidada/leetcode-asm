#include "test_util.h"

int maximalRectangle(char **matrix, int matrixSize, int *matrixColSize);

static void check_case(char **rows, int rn, int cn, int expect)
{
    char **m = (char **)malloc(sizeof(char *) * (size_t)(rn > 0 ? rn : 1));
    for (int i = 0; i < rn; i++) {
        m[i] = (char *)malloc((size_t)cn + 1);
        memcpy(m[i], rows[i], (size_t)cn + 1);
    }
    int *cols = (int *)malloc(sizeof(int) * (size_t)(rn > 0 ? rn : 1));
    for (int i = 0; i < rn; i++) {
        cols[i] = cn;
    }
    CHECK_EQ_INT(maximalRectangle(m, rn, cols), expect);
    for (int i = 0; i < rn; i++) {
        free(m[i]);
    }
    free(m);
    free(cols);
}

int main(void)
{
    {
        char *r[] = {"10100", "10111", "11111", "10010"};
        check_case(r, 4, 5, 6);
    }
    {
        char *r[] = {"0"};
        check_case(r, 1, 1, 0);
    }
    {
        char *r[] = {"1"};
        check_case(r, 1, 1, 1);
    }
    {
        char *r[] = {"11"};
        check_case(r, 1, 2, 2);
    }
    {
        char *r[] = {"111", "111", "111"};
        check_case(r, 3, 3, 9);
    }
    {
        char *r[] = {"10", "01"};
        check_case(r, 2, 2, 1);
    }

    puts("85. Maximal Rectangle: OK");
    return 0;
}
