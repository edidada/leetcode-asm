#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int lengthAfterTransformations(char *s, int t, int *nums, int numsSize);

static void fill(int *a, int v)
{
    for (int i = 0; i < 26; ++i)
        a[i] = v;
}

int main(void)
{
    int nums[26];

    fill(nums, 1);
    char s1[] = "abc";
    CHECK_EQ_INT(lengthAfterTransformations(s1, 5, nums, 26), 3);

    fill(nums, 2);
    char s2[] = "abc";
    CHECK_EQ_INT(lengthAfterTransformations(s2, 3, nums, 26), 24);

    fill(nums, 3);
    char s3[] = "a";
    CHECK_EQ_INT(lengthAfterTransformations(s3, 2, nums, 26), 9);

    fill(nums, 26);
    char s4[] = "z";
    CHECK_EQ_INT(lengthAfterTransformations(s4, 2, nums, 26), 676);

    fill(nums, 2);
    char s5[] = "hello";
    CHECK_EQ_INT(lengthAfterTransformations(s5, 0, nums, 26), 5);

    fill(nums, 2);
    char s6[] = "z";
    CHECK_EQ_INT(lengthAfterTransformations(s6, 1, nums, 26), 2);

    puts("3337. Total Characters in String After Transformations II: OK");
    return 0;
}
