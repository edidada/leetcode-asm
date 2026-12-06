#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfWeakCharacters(int **properties, int propertiesSize,
                           int *propertiesColSize);

int main(void)
{
    int a1[] = {5, 5}, b1[] = {6, 3}, c1[] = {3, 6};
    int *p1[] = {a1, b1, c1};
    int s1[] = {2, 2, 2};
    CHECK_EQ_INT(numberOfWeakCharacters(p1, 3, s1), 0);

    int a2[] = {2, 2}, b2[] = {3, 3};
    int *p2[] = {a2, b2};
    int s2[] = {2, 2};
    CHECK_EQ_INT(numberOfWeakCharacters(p2, 2, s2), 0);

    int a3[] = {1, 5}, b3[] = {10, 4}, c3[] = {4, 3};
    int *p3[] = {a3, b3, c3};
    int s3[] = {2, 2, 2};
    CHECK_EQ_INT(numberOfWeakCharacters(p3, 3, s3), 1);

    int a4[] = {7, 9}, b4[] = {10, 7}, c4[] = {6, 9};
    int d4[] = {10, 4}, e4[] = {7, 5};
    int *p4[] = {a4, b4, c4, d4, e4};
    int s4[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(numberOfWeakCharacters(p4, 5, s4), 1);

    int a5[] = {1, 1}, b5[] = {2, 1}, c5[] = {3, 1};
    int *p5[] = {a5, b5, c5};
    int s5[] = {2, 2, 2};
    CHECK_EQ_INT(numberOfWeakCharacters(p5, 3, s5), 0);

    puts("1996. The Number of Weak Characters in the Game: OK");
    return 0;
}
