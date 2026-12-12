#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int lengthAfterTransformations(char *s, int t);

int main(void)
{
    char s1[] = "abcyy";
    CHECK_EQ_INT(lengthAfterTransformations(s1, 2), 7);

    char s2[] = "azbk";
    CHECK_EQ_INT(lengthAfterTransformations(s2, 1), 5);

    char s3[] = "a";
    CHECK_EQ_INT(lengthAfterTransformations(s3, 0), 1);

    char s4[] = "z";
    CHECK_EQ_INT(lengthAfterTransformations(s4, 1), 2);

    char s5[] = "z";
    CHECK_EQ_INT(lengthAfterTransformations(s5, 5), 2);

    char s6[] = "y";
    CHECK_EQ_INT(lengthAfterTransformations(s6, 2), 2);

    puts("3335. Total Characters in String After Transformations I: OK");
    return 0;
}
