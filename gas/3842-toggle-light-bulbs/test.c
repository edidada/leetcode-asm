#include <stdbool.h>
#include "test_util.h"

int *toggleLightBulbs(int *bulbs, int bulbsSize, int *returnSize);

int main(void)
{
    int a[] = {2, 2, 3, 5};
    int n1 = 0;
    int *r1 = toggleLightBulbs(a, 4, &n1);
    int e1[] = {3, 5};
    CHECK_EQ_INT(n1, 2);
    CHECK_INT_ARRAY(r1, e1, 2);

    int b[] = {1, 1};
    int n2 = 0;
    (void)toggleLightBulbs(b, 2, &n2);
    CHECK_EQ_INT(n2, 0);

    int c[] = {100, 1, 100};
    int n3 = 0;
    int *r3 = toggleLightBulbs(c, 3, &n3);
    int e3[] = {1};
    CHECK_EQ_INT(n3, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    puts("3842. Toggle Light Bulbs: OK");
    return 0;
}