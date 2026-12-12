#include "test_util.h"

int *smallestSufficientTeam(char **req_skills, int rs, char ***people, int ps,
                            int *peopleColSize, int *returnSize);

static int has(int *a, int n, int v)
{
    for (int i = 0; i < n; i++)
        if (a[i] == v) return 1;
    return 0;
}

int main(void)
{
    char *req1[] = {"java", "nodejs", "reactjs"};
    char *p0[] = {"java"};
    char *p1[] = {"nodejs"};
    char *p2[] = {"nodejs", "reactjs"};
    char **people1[] = {p0, p1, p2};
    int pc1[] = {1, 1, 2};
    int n1 = 0;
    int *r1 = smallestSufficientTeam(req1, 3, people1, 3, pc1, &n1);
    CHECK_EQ_INT(n1, 2);
    CHECK(has(r1, n1, 0));
    CHECK(has(r1, n1, 2));

    char *req2[] = {"algorithms", "math", "java", "reactjs", "csharp", "aws"};
    char *q0[] = {"algorithms", "math", "java"};
    char *q1[] = {"algorithms", "math", "reactjs"};
    char *q2[] = {"java", "csharp", "aws"};
    char *q3[] = {"reactjs", "csharp"};
    char *q4[] = {"csharp", "math"};
    char *q5[] = {"aws", "java"};
    char **people2[] = {q0, q1, q2, q3, q4, q5};
    int pc2[] = {3, 3, 3, 2, 2, 2};
    int n2 = 0;
    int *r2 = smallestSufficientTeam(req2, 6, people2, 6, pc2, &n2);
    CHECK_EQ_INT(n2, 2);
    CHECK(has(r2, n2, 1));
    CHECK(has(r2, n2, 2));

    char *req3[] = {"a"};
    char *u0[] = {"a"};
    char **people3[] = {u0};
    int pc3[] = {1};
    int n3 = 0;
    int *r3 = smallestSufficientTeam(req3, 1, people3, 1, pc3, &n3);
    CHECK_EQ_INT(n3, 1);
    CHECK(has(r3, n3, 0));
    puts("1125. Smallest Sufficient Team: OK");
    return 0;
}