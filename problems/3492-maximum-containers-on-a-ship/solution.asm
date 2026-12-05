; LeetCode 3492. Maximum Containers on a Ship
; int maxContainers(int n, int w, int maxWeight)
; 船最多放 n*n 个集装箱，重量限制最多放 maxWeight/w 个，取两者较小值。
;
; System V AMD64 ABI: edi = n, esi = w, edx = maxWeight

default rel

section .text
global maxContainers
maxContainers:
    mov     ecx, edi
    imul    ecx, ecx                ; capacity = n * n
    mov     eax, edx                ; maxWeight
    xor     edx, edx
    div     esi                     ; maxWeight / w
    cmp     eax, ecx
    jle     .done
    mov     eax, ecx
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
