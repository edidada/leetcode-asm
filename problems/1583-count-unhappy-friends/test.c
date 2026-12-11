#include "test_util.h"

int unhappyFriends(int n, int **preferences, int preferencesSize, int *preferencesColSize,
                   int **pairs, int pairsSize, int *pairsColSize);

int main(void)
{
    int p00[] = {1, 2, 3}, p01[] = {3, 2, 0}, p02[] = {3, 1, 0}, p03[] = {1, 2, 0};
    int *pref1[] = {p00, p01, p02, p03};
    int pc1[] = {3, 3, 3, 3};
    int q10[] = {0, 1}, q11[] = {2, 3};
    int *pr1[] = {q10, q11};
    int qc1[] = {2, 2};
    CHECK_EQ_INT(unhappyFriends(4, pref1, 4, pc1, pr1, 2, qc1), 2);

    int r00[] = {1}, r01[] = {0};
    int *pref2[] = {r00, r01};
    int pc2[] = {1, 1};
    int s00[] = {1, 0};
    int *pr2[] = {s00};
    int qc2[] = {2};
    CHECK_EQ_INT(unhappyFriends(2, pref2, 2, pc2, pr2, 1, qc2), 0);

    int t00[] = {1, 3, 2}, t01[] = {2, 3, 0}, t02[] = {1, 3, 0}, t03[] = {0, 2, 1};
    int *pref3[] = {t00, t01, t02, t03};
    int pc3[] = {3, 3, 3, 3};
    int u00[] = {1, 3}, u01[] = {0, 2};
    int *pr3[] = {u00, u01};
    int qc3[] = {2, 2};
    CHECK_EQ_INT(unhappyFriends(4, pref3, 4, pc3, pr3, 2, qc3), 4);

    puts("1583. Count Unhappy Friends: OK");
    return 0;
}
