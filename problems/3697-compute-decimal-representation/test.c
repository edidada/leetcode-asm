#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *decimalRepresentation(int n, int *returnSize);

int main(void)
{
    int n1 = 0;
    int *r1 = decimalRepresentation(537, &n1);
    int e1[] = {500, 30, 7};
    CHECK_EQ_INT(n1, 3);
    CHECK_INT_ARRAY(r1, e1, 3);

    int n2 = 0;
    int *r2 = decimalRepresentation(102, &n2);
    int e2[] = {100, 2};
    CHECK_EQ_INT(n2, 2);
    CHECK_INT_ARRAY(r2, e2, 2);

    int n3 = 0;
    int *r3 = decimalRepresentation(6, &n3);
    int e3[] = {6};
    CHECK_EQ_INT(n3, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    int n4 = 0;
    int *r4 = decimalRepresentation(1000000000, &n4);
    int e4[] = {1000000000};
    CHECK_EQ_INT(n4, 1);
    CHECK_INT_ARRAY(r4, e4, 1);

    int n5 = 0;
    int *r5 = decimalRepresentation(909, &n5);
    int e5[] = {900, 9};
    CHECK_EQ_INT(n5, 2);
    CHECK_INT_ARRAY(r5, e5, 2);

    puts("3697. Compute Decimal Representation: OK");
    return 0;
}
