#include "e1.h"
#include <stdio.h>

int is_suffix(const char* s1, const char* s2){

    const char *a = s1;
    const char *c = s2;

L1:
    if (*a == 0) goto L2;
    a++;
    goto L1;

L2:
    if (*c == 0) goto L3;
    c++;
    goto L2;

L3:
    if (a - s1 == 0) goto E;
    if (c - s2 == 0) goto E;
    a--;
    c--;
    char dl = *c;
    if (dl - *a != 0) goto E;
    goto L3;

E:
    if (s1 != a) goto R;
    if (*a == *c) return 1;
    
R:
    return 0;
}
