#include "test_util.h"

int *diStringMatch(char *s, int *returnSize);

int main(void)
{
    int size = 0;
    int e1[] = {0, 4, 1, 3, 2};
    int *r = diStringMatch("IDID", &size);
    CHECK_EQ_INT(size, 5);
    CHECK_INT_ARRAY(r, e1, 5);

    int e2[] = {0, 1, 2, 3};
    r = diStringMatch("III", &size);
    CHECK_EQ_INT(size, 4);
    CHECK_INT_ARRAY(r, e2, 4);

    int e3[] = {3, 2, 0, 1};
    r = diStringMatch("DDI", &size);
    CHECK_INT_ARRAY(r, e3, 4);

    int e4[] = {0, 1, 2, 3, 4, 5, 6};
    r = diStringMatch("IIIIIII", &size);
    CHECK_INT_ARRAY(r, e4, 7);

    puts("942. DI String Match: OK");
    return 0;
}
