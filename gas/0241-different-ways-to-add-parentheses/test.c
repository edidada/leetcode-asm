#include "test_util.h"

int *diffWaysToCompute(char *expression, int *returnSize);

int main(void)
{
    {
        int n = 0;
        int *r = diffWaysToCompute("2-1-1", &n);
        CHECK_EQ_INT(n, 2);
        int s = 0;
        for (int i = 0; i < n; ++i) s += r[i];
        CHECK_EQ_INT(s, 2);
    }
    {
        int n = 0;
        int *r = diffWaysToCompute("2*3-4*5", &n);
        CHECK_EQ_INT(n, 5);
        long long s = 0;
        for (int i = 0; i < n; ++i) s += r[i];
        CHECK_EQ_INT(s, -34);
    }
    {
        int n = 0;
        int *r = diffWaysToCompute("42", &n);
        CHECK_EQ_INT(n, 1);
        CHECK_EQ_INT(r[0], 42);
    }
    puts("241. Different Ways to Add Parentheses: OK");
    return 0;
}