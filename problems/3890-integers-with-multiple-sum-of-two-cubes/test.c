#include <stdbool.h>
#include "test_util.h"

int *findGoodIntegers(int n, int *returnSize);

int main(void)
{
    int n1 = 0;
    int *r1 = findGoodIntegers(4104, &n1);
    int e1[] = {1729, 4104};
    CHECK_EQ_INT(n1, 2);
    CHECK_INT_ARRAY(r1, e1, 2);

    int n2 = 0;
    int *r2 = findGoodIntegers(578, &n2);
    CHECK_EQ_INT(n2, 0);
    (void)r2;

    int n3 = 0;
    int *r3 = findGoodIntegers(1728, &n3);
    CHECK_EQ_INT(n3, 0);
    (void)r3;

    int n4 = 0;
    int *r4 = findGoodIntegers(1729, &n4);
    int e4[] = {1729};
    CHECK_EQ_INT(n4, 1);
    CHECK_INT_ARRAY(r4, e4, 1);

    puts("3890. Integers With Multiple Sum of Two Cubes: OK");
    return 0;
}