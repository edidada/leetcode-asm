; LeetCode 3638. Maximum Balanced Shipments
; int maxBalancedShipments(int* weight, int weightSize)
;
default rel

section .text
global maxBalancedShipments
maxBalancedShipments:
    xor     eax, eax
    xor     r8d, r8d
    xor     ecx, ecx
.l:
    cmp     ecx, esi
    jge     .d
    movsxd  rdx, ecx
    mov     edx, [rdi + rdx*4]
    cmp     r8d, edx
    jle     .up
    inc     eax
    xor     r8d, r8d
    jmp     .n
.up:
    mov     r8d, edx
.n:
    inc     ecx
    jmp     .l
.d:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
