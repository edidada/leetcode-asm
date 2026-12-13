#include "test_util.h"

void wiggleSort(int *nums, int numsSize);

static const char *check_wiggle(int *a, int n)
{
    for (int i = 0; i + 1 < n; i++) {
        if ((i & 1) == 0) {
            if (!(a[i] < a[i + 1])) return "expect a[i] < a[i+1] at even i";
        } else {
            if (!(a[i] > a[i + 1])) return "expect a[i] > a[i+1] at odd i";
        }
    }
    return NULL;
}

int main(void)
{
    {
        int a[] = {1, 5, 1, 1, 6, 4};
        wiggleSort(a, 6);
        CHECK(check_wiggle(a, 6) == NULL);
    }
    {
        int a[] = {1, 3, 2, 2, 3, 1};
        wiggleSort(a, 6);
        CHECK(check_wiggle(a, 6) == NULL);
    }
    {
        int a[] = {4, 5, 5, 6};
        wiggleSort(a, 4);
        CHECK(check_wiggle(a, 4) == NULL);
    }
    {
        int a[] = {1, 1, 2, 1, 2, 2, 1};
        wiggleSort(a, 7);
        CHECK(check_wiggle(a, 7) == NULL);
    }
    {
        int a[] = {1};
        wiggleSort(a, 1);
        CHECK_EQ_INT(a[0], 1);
    }

    puts("324. Wiggle Sort II: OK");
    return 0;
}