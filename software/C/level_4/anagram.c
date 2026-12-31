#include <stdio.h>
#include <string.h>

int main() {
    char s[100002], t[100002];
    int freq[128] = {0};
    int i, n, m;

    if (fgets(s, sizeof(s), stdin) == NULL) {
        printf("String 1 must be between 1 and 100000 characters");
        return 0;
    }

    s[strcspn(s, "\n")] = '\0';
    n = strlen(s);

    if (n < 1 || n > 100000 || strspn(s, " ") == n) {
        printf("String 1 must be between 1 and 100000 characters");
        return 0;
    }

    for (i = 0; i < n; i++) {
        if ((s[i] < 'a' || s[i] > 'z') && s[i] != ' ') {
            printf("Invalid character in first string");
            return 0;
        }
        freq[(int)s[i]]++;
    }

    if (fgets(t, sizeof(t), stdin) == NULL) {
        printf("String 2 must be between 1 and 100000 characters");
        return 0;
    }

    t[strcspn(t, "\n")] = '\0';
    m = strlen(t);

    if (m < 1 || m > 100000 || strspn(t, " ") == m) {
        printf("String 2 must be between 1 and 100000 characters");
        return 0;
    }

    for (i = 0; i < m; i++) {
        if ((t[i] < 'a' || t[i] > 'z') && t[i] != ' ') {
            printf("Invalid character in second string");
            return 0;
        }
        freq[(int)t[i]]--;
    }

    for (i = 0; i < 128; i++) {
        if (freq[i] != 0) {
            printf("False");
            return 0;
        }
    }

    printf("True");
    return 0;
}
