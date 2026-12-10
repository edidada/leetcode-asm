#include "leetcode.h"
#include "test_util.h"

static int cmp_int(const void *a, const void *b)
{
    int x = *(const int *)a;
    int y = *(const int *)b;
    return (x > y) - (x < y);
}

static void check_case(int *values, int n)
{
    int *copy = NULL;
    if (n > 0) {
        copy = malloc((size_t)n * sizeof(*copy));
        CHECK(copy != NULL);
        memcpy(copy, values, (size_t)n * sizeof(*copy));
    }

    int return_size = -1;
    int *result = sortArray(values, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    if (n == 0) {
        free(copy);
        return;
    }
    CHECK(result != NULL);

    qsort(copy, (size_t)n, sizeof(*copy), cmp_int);
    CHECK_INT_ARRAY(result, copy, n);
    free(copy);
}

int main(void)
{
    int a1[] = {5, 2, 3, 1};
    check_case(a1, 4);

    int a2[] = {5, 1, 1, 2, 0, 0};
    check_case(a2, 6);

    int a3[] = {-1, -5, 3, 0, 2, -2};
    check_case(a3, 6);

    int a4[] = {1};
    check_case(a4, 1);

    int a5[] = {2, 1};
    check_case(a5, 2);

    int a6[] = {1, 1, 1, 1};
    check_case(a6, 4);

    int a7[1000];
    unsigned int seed = 12345u;
    for (int i = 0; i < 1000; ++i) {
        seed = seed * 1103515245u + 12345u;
        a7[i] = (int)(seed % 20001u) - 10000;
    }
    check_case(a7, 1000);

    check_case(NULL, 0);

    puts("912. Sort an Array: OK");
    return 0;
}
