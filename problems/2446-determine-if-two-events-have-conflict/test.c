#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool haveConflict(char **event1, int *event1Size, char **event2,
                  int *event2Size);

int main(void)
{
    static char *e1[] = {(char *)"01:15", (char *)"02:00"};
    static char *e2[] = {(char *)"02:00", (char *)"03:00"};
    static char *e3[] = {(char *)"01:00", (char *)"02:00"};
    static char *e4[] = {(char *)"01:20", (char *)"03:00"};
    static char *e5[] = {(char *)"10:00", (char *)"11:00"};
    static char *e6[] = {(char *)"14:00", (char *)"15:00"};
    static char *e7[] = {(char *)"00:00", (char *)"23:59"};
    static char *e8[] = {(char *)"00:00", (char *)"23:59"};
    int s1 = 2, s2 = 2;

    CHECK(haveConflict(e1, &s1, e2, &s2));
    CHECK(haveConflict(e3, &s1, e4, &s2));
    CHECK(!haveConflict(e5, &s1, e6, &s2));
    CHECK(haveConflict(e7, &s1, e8, &s2));

    puts("2446. Determine if Two Events Have Conflict: OK");
    return 0;
}
