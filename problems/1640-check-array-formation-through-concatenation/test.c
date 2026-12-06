#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canFormArray(int *arr, int arrSize, int **pieces, int piecesSize,
                  int *piecesColSize);

int main(void)
{
    int a1[] = {15, 88};
    int p1a[] = {88};
    int p1b[] = {15};
    int *p1[] = {p1a, p1b};
    int c1[] = {1, 1};
    CHECK(canFormArray(a1, 2, p1, 2, c1));

    int a2[] = {49, 18, 16};
    int p2a[] = {16, 18, 49};
    int *p2[] = {p2a};
    int c2[] = {3};
    CHECK(!canFormArray(a2, 3, p2, 1, c2));

    int a3[] = {91, 4, 64, 78};
    int p3a[] = {78};
    int p3b[] = {4, 64};
    int p3c[] = {91};
    int *p3[] = {p3a, p3b, p3c};
    int c3[] = {1, 2, 1};
    CHECK(canFormArray(a3, 4, p3, 3, c3));

    int a4[] = {1, 3, 5, 7};
    int p4a[] = {1, 3};
    int p4b[] = {5};
    int p4c[] = {7};
    int *p4[] = {p4a, p4b, p4c};
    int c4[] = {2, 1, 1};
    CHECK(canFormArray(a4, 4, p4, 3, c4));

    int a5[] = {1, 2, 3};
    int p5a[] = {1};
    int p5b[] = {2, 3};
    int *p5[] = {p5a, p5b};
    int c5[] = {1, 2};
    CHECK(canFormArray(a5, 3, p5, 2, c5));

    int a6[] = {1, 2, 3};
    int p6a[] = {1, 3};
    int *p6[] = {p6a};
    int c6[] = {2};
    CHECK(!canFormArray(a6, 3, p6, 1, c6));

    int a7[] = {5};
    int p7a[] = {5};
    int *p7[] = {p7a};
    int c7[] = {1};
    CHECK(canFormArray(a7, 1, p7, 1, c7));

    int a8[] = {1, 2};
    int p8a[] = {2};
    int p8b[] = {1};
    int *p8[] = {p8a, p8b};
    int c8[] = {1, 1};
    CHECK(canFormArray(a8, 2, p8, 2, c8));

    int a9[] = {1, 2, 3, 4};
    int p9a[] = {1, 2};
    int p9b[] = {3, 4};
    int *p9[] = {p9a, p9b};
    int c9[] = {2, 2};
    CHECK(canFormArray(a9, 4, p9, 2, c9));

    int a10[] = {1, 2, 3, 4};
    int p10a[] = {1, 2, 3, 4};
    int *p10[] = {p10a};
    int c10[] = {4};
    CHECK(canFormArray(a10, 4, p10, 1, c10));

    int a11[] = {1, 2, 3, 4};
    int p11a[] = {1, 2, 4};
    int *p11[] = {p11a};
    int c11[] = {3};
    CHECK(!canFormArray(a11, 4, p11, 1, c11));

    puts("1640. Check Array Formation Through Concatenation: OK");
    return 0;
}
