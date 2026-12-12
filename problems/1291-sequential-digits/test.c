#include "test_util.h"

int *sequentialDigits(int low, int high, int *returnSize);

int main(void)
{
    int n1 = 0;
    int *o1 = sequentialDigits(100, 300, &n1);
    CHECK_EQ_INT(n1, 2);
    int e1[] = {123, 234};
    CHECK_INT_ARRAY(o1, e1, 2);

    int n2 = 0;
    int *o2 = sequentialDigits(1000, 13000, &n2);
    CHECK_EQ_INT(n2, 7);
    int e2[] = {1234, 2345, 3456, 4567, 5678, 6789, 12345};
    CHECK_INT_ARRAY(o2, e2, 7);

    int n3 = 0;
    int *o3 = sequentialDigits(10, 1000000000, &n3);
    CHECK_EQ_INT(n3, 36);
    CHECK_EQ_INT(o3[0], 12);
    CHECK_EQ_INT(o3[35], 123456789);
    puts("1291. Sequential Digits: OK");
    return 0;
}