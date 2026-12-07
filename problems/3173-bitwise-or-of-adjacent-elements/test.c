#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *orArray(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a[] = {2, 3, 1, 4};
    int rs1 = 0;
    int *r1 = orArray(a, 4, &rs1);
    int e1[] = {3, 3, 5};
    CHECK_EQ_INT(rs1, 3);
    CHECK_INT_ARRAY(r1, e1, 3);

    int b[] = {1, 3, 5};
    int rs2 = 0;
    int *r2 = orArray(b, 3, &rs2);
    int e2[] = {3, 7};
    CHECK_EQ_INT(rs2, 2);
    CHECK_INT_ARRAY(r2, e2, 2);

    int c[] = {7};
    int rs3 = 0;
    int *r3 = orArray(c, 1, &rs3);
    CHECK_EQ_INT(rs3, 0);
    CHECK(r3 != NULL);

    puts("3173. Bitwise OR of Adjacent Elements: OK");
    return 0;
}
