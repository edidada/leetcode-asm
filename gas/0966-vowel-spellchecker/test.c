#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    char *w1[] = {"KiTe", "kite", "hare", "Hare"};
    char *q1[] = {"kite", "Kite", "KiTe", "Hare", "HARE", "Hear", "hear",
                  "keti", "keet", "keto"};
    char *e1[] = {"kite", "KiTe", "KiTe", "Hare", "hare", "", "", "KiTe",
                  "", "KiTe"};
    int rs = 0;
    char **r1 = spellchecker(w1, 4, q1, 10, &rs);
    CHECK_EQ_INT(rs, 10);
    for (int i = 0; i < 10; i++) CHECK_STR_EQ(r1[i], e1[i]);

    char *w2[] = {"yellow"};
    char *q2[] = {"YellOw"};
    char **r2 = spellchecker(w2, 1, q2, 1, &rs);
    CHECK_STR_EQ(r2[0], "yellow");
    puts("966. Vowel Spellchecker: OK");
    return 0;
}