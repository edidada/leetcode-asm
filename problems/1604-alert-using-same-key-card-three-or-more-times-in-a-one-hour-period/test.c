#include "test_util.h"

char **alertNames(char **keyName, int keyNameSize, char **keyTime, int keyTimeSize, int *returnSize);

int main(void)
{
    char *n1[] = {"daniel", "daniel", "daniel", "luis", "luis", "luis", "luis"};
    char *t1[] = {"10:00", "10:40", "11:00", "09:00", "09:20", "09:40", "10:00"};
    int sz = 0;
    char **o1 = alertNames(n1, 7, t1, 7, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_STR_EQ(o1[0], "daniel");
    CHECK_STR_EQ(o1[1], "luis");

    char *n2[] = {"alice", "alice", "alice", "bob", "bob", "bob", "bob"};
    char *t2[] = {"12:01", "12:00", "18:00", "21:00", "21:20", "21:30", "23:00"};
    char **o2 = alertNames(n2, 7, t2, 7, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_STR_EQ(o2[0], "bob");

    char *n3[] = {"john", "john", "john"};
    char *t3[] = {"23:58", "23:59", "00:01"};
    alertNames(n3, 3, t3, 3, &sz);
    CHECK_EQ_INT(sz, 0);

    char *n4[] = {"leslie", "leslie", "leslie", "clare", "clare", "clare"};
    char *t4[] = {"13:00", "13:20", "14:00", "18:00", "18:00", "18:00"};
    char **o4 = alertNames(n4, 6, t4, 6, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_STR_EQ(o4[0], "clare");
    CHECK_STR_EQ(o4[1], "leslie");

    puts("1604. Alert Using Same Key-Card Three or More Times in a One Hour Period: OK");
    return 0;
}
