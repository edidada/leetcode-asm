#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int n = 0;
    char *s1[] = {"/*Test program */", "int main()", "{ ", "  // variable declaration ", "int a, b, c;", "/* This is a test", "   multiline  ", "   comment for ", "   testing */", "a = b + c;", "}"};
    char **r1 = removeComments(s1, 11, &n);
    CHECK_EQ_INT(n, 6);
    CHECK_STR_EQ(r1[0], (char *)"int main()");
    CHECK_STR_EQ(r1[1], (char *)"{ ");
    CHECK_STR_EQ(r1[2], (char *)"  ");
    CHECK_STR_EQ(r1[3], (char *)"int a, b, c;");
    CHECK_STR_EQ(r1[4], (char *)"a = b + c;");
    CHECK_STR_EQ(r1[5], (char *)"}");

    char *s2[] = {"a//b", "c"};
    char **r2 = removeComments(s2, 2, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_STR_EQ(r2[0], (char *)"a");
    CHECK_STR_EQ(r2[1], (char *)"c");

    char *s3[] = {"a/*b", "c*/d", "e"};
    char **r3 = removeComments(s3, 3, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_STR_EQ(r3[0], (char *)"ad");
    CHECK_STR_EQ(r3[1], (char *)"e");

    char *s4[] = {"/*a*/"};
    char **r4 = removeComments(s4, 1, &n);
    CHECK_EQ_INT(n, 0);
    (void)r4;

    char *s5[] = {"int a = 1; // x", "/* y */ int b = 2;"};
    char **r5 = removeComments(s5, 2, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_STR_EQ(r5[0], (char *)"int a = 1; ");
    CHECK_STR_EQ(r5[1], (char *)" int b = 2;");
    puts("722. Remove Comments: OK");
    return 0;
}