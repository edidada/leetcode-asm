#include <stdbool.h>
#include "test_util.h"

int *scoreValidator(char **events, int eventsSize, int *returnSize);

int main(void)
{
    char *e1[] = {"1", "4", "W", "6", "WD"};
    int n1 = 0;
    int *r1 = scoreValidator(e1, 5, &n1);
    int x1[] = {12, 1};
    CHECK_EQ_INT(n1, 2);
    CHECK_INT_ARRAY(r1, x1, 2);

    char *e2[] = {"WD", "NB", "0", "4", "4"};
    int n2 = 0;
    int *r2 = scoreValidator(e2, 5, &n2);
    int x2[] = {10, 0};
    CHECK_EQ_INT(n2, 2);
    CHECK_INT_ARRAY(r2, x2, 2);

    char *e3[] = {"W", "W", "W", "W", "W", "W", "W", "W", "W", "W", "W"};
    int n3 = 0;
    int *r3 = scoreValidator(e3, 11, &n3);
    int x3[] = {0, 10};
    CHECK_EQ_INT(n3, 2);
    CHECK_INT_ARRAY(r3, x3, 2);

    char *e4[] = {"6", "W", "6"};
    int n4 = 0;
    int *r4 = scoreValidator(e4, 3, &n4);
    int x4[] = {12, 1};
    CHECK_EQ_INT(n4, 2);
    CHECK_INT_ARRAY(r4, x4, 2);

    puts("3921. Score Validator: OK");
    return 0;
}