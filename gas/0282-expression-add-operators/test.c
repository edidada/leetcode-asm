#include <stdio.h>
#include <string.h>
#include "leetcode.h"
#include "test_util.h"

static int count_of(char **res, int n, const char *want) {
    int c = 0;
    for (int i = 0; i < n; i++) if (strcmp(res[i], want) == 0) c++;
    return c;
}

static void check_case(char *num, int target, const char **want, int wantN) {
    int n = 0;
    char **res = addOperators(num, target, &n);
    CHECK_EQ_INT(n, wantN);
    for (int i = 0; i < wantN; i++) CHECK_EQ_INT(count_of(res, n, want[i]), 1);
}

int main(void) {
    const char *w1[] = {"1+2+3", "1*2*3"};
    const char *w2[] = {"2*3+2", "2+3*2"};
    const char *w3[] = {"1*0+5", "10-5"};
    const char *w4[] = {"0+0", "0-0", "0*0"};
    check_case("123", 6, w1, 2);
    check_case("232", 8, w2, 2);
    check_case("105", 5, w3, 2);
    check_case("00", 0, w4, 3);
    check_case("3456237490", 9191, NULL, 0);
    puts("282. Expression Add Operators: OK");
    return 0;
}