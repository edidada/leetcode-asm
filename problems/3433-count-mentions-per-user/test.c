#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int *countMentions(int numberOfUsers, char **events, int eventsSize,
                   int *returnSize);

static void check(int users, char **events, int n, const int *expect)
{
    int size = 0;
    int *r = countMentions(users, events, n, &size);
    CHECK_EQ_INT(size, users);
    CHECK_INT_ARRAY(r, expect, users);
}

int main(void)
{
    char *e1[] = {"MESSAGE 10 id1 id0", "OFFLINE 11 0", "MESSAGE 71 HERE"};
    int x1[] = {2, 2};
    check(2, e1, 3, x1);

    char *e2[] = {"MESSAGE 10 id1 id0", "OFFLINE 11 0", "MESSAGE 12 ALL"};
    int x2[] = {2, 2};
    check(2, e2, 3, x2);

    char *e3[] = {"OFFLINE 10 0", "MESSAGE 12 HERE"};
    int x3[] = {0, 1};
    check(2, e3, 2, x3);

    char *e4[] = {"OFFLINE 10 0", "MESSAGE 12 HERE", "MESSAGE 9 id0 id1"};
    int x4[] = {1, 2};
    check(2, e4, 3, x4);

    char *e5[] = {"MESSAGE 5 id0 id0 id1"};
    int x5[] = {2, 1};
    check(2, e5, 1, x5);

    char *e6[] = {"OFFLINE 10 0", "MESSAGE 70 HERE"};
    int x6[] = {1, 1};
    check(2, e6, 2, x6);

    char *e7[] = {"OFFLINE 10 0", "MESSAGE 12 id0"};
    int x7[] = {1, 0};
    check(2, e7, 2, x7);

    puts("3433. Count Mentions per User: OK");
    return 0;
}
