#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *decode(int *encoded, int encodedSize, int *returnSize);

int main(void)
{
    int e1[] = {3, 1};
    int n1 = 0;
    int *r1 = decode(e1, 2, &n1);
    int x1[] = {1, 2, 3};
    CHECK_EQ_INT(n1, 3);
    CHECK_INT_ARRAY(r1, x1, 3);

    int e2[] = {6, 5, 4, 6};
    int n2 = 0;
    int *r2 = decode(e2, 4, &n2);
    int x2[] = {2, 4, 1, 5, 3};
    CHECK_EQ_INT(n2, 5);
    CHECK_INT_ARRAY(r2, x2, 5);

    int e3[] = {3, 1, 7, 1};
    int n3 = 0;
    int *r3 = decode(e3, 4, &n3);
    int x3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(n3, 5);
    CHECK_INT_ARRAY(r3, x3, 5);

    puts("1734. Decode XORed Permutation: OK");
    return 0;
}
