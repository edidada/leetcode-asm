#include "test_util.h"

void rotate(int **matrix, int matrixSize, int *matrixColSize);

static void check_case(const int *flat, int n, const int *expected)
{
    int **m = (int **)malloc(sizeof(int *) * (size_t)n);
    int *cols = (int *)malloc(sizeof(int) * (size_t)n);
    for (int i = 0; i < n; i++) {
        m[i] = (int *)malloc(sizeof(int) * (size_t)n);
        memcpy(m[i], flat + (size_t)i * (size_t)n, sizeof(int) * (size_t)n);
        cols[i] = n;
    }

    rotate(m, n, cols);

    for (int i = 0; i < n; i++) {
        CHECK_INT_ARRAY(m[i], expected + (size_t)i * (size_t)n, n);
    }
}

int main(void)
{
    {
        int in[] = {1, 2, 3, 4, 5, 6, 7, 8, 9};
        int ex[] = {7, 4, 1, 8, 5, 2, 9, 6, 3};
        check_case(in, 3, ex);
    }
    {
        int in[] = {5, 1, 9, 11, 2, 4, 8, 10, 13, 3, 6, 7, 15, 14, 12, 16};
        int ex[] = {15, 13, 2, 5, 14, 3, 4, 1, 12, 6, 8, 9, 16, 7, 10, 11};
        check_case(in, 4, ex);
    }
    {
        int in[] = {1};
        int ex[] = {1};
        check_case(in, 1, ex);
    }
    {
        int in[] = {1, 2, 3, 4};
        int ex[] = {3, 1, 4, 2};
        check_case(in, 2, ex);
    }

    /* 随机：与朴素「目标 (j, n-1-i) = 原 (i, j)」对拍，尺寸 1..20 */
    unsigned seed = 24681357u;
    for (int it = 0; it < 200; it++) {
        seed = seed * 1103515245u + 12345u;
        int n = 1 + (int)((seed >> 16) % 20);
        int *in = (int *)malloc(sizeof(int) * (size_t)n * (size_t)n);
        int *ex = (int *)malloc(sizeof(int) * (size_t)n * (size_t)n);
        for (int i = 0; i < n * n; i++) {
            seed = seed * 1103515245u + 12345u;
            in[i] = (int)((seed >> 16) % 2000) - 1000;
        }
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                ex[(size_t)j * (size_t)n + (size_t)(n - 1 - i)] = in[(size_t)i * (size_t)n + (size_t)j];
            }
        }
        check_case(in, n, ex);
        free(in);
        free(ex);
    }

    puts("48. Rotate Image: OK");
    return 0;
}
