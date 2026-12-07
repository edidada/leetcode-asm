#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int firstCompleteIndex(int *arr, int arrSize, int **mat, int matSize,
                       int *matColSize);

int main(void)
{
    int arr1[] = {1, 3, 4, 2};
    int m1a[] = {1, 4};
    int m1b[] = {2, 3};
    int *mat1[] = {m1a, m1b};
    int c1[] = {2, 2};
    CHECK_EQ_INT(firstCompleteIndex(arr1, 4, mat1, 2, c1), 2);

    int arr2[] = {2, 8, 7, 4, 1, 3, 5, 6, 9};
    int m2a[] = {2, 8, 7};
    int m2b[] = {4, 1, 3};
    int m2c[] = {5, 6, 9};
    int *mat2[] = {m2a, m2b, m2c};
    int c2[] = {3, 3, 3};
    CHECK_EQ_INT(firstCompleteIndex(arr2, 9, mat2, 3, c2), 2);

    int arr3[] = {1, 2, 3, 4};
    int m3a[] = {1, 2};
    int m3b[] = {3, 4};
    int *mat3[] = {m3a, m3b};
    int c3[] = {2, 2};
    CHECK_EQ_INT(firstCompleteIndex(arr3, 4, mat3, 2, c3), 1);

    int arr4[] = {1};
    int m4a[] = {1};
    int *mat4[] = {m4a};
    int c4[] = {1};
    CHECK_EQ_INT(firstCompleteIndex(arr4, 1, mat4, 1, c4), 0);

    puts("2661. First Completely Painted Row or Column: OK");
    return 0;
}
