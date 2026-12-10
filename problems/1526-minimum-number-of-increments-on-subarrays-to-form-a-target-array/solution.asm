; LeetCode 1526. Minimum Number of Increments on Subarrays to Form a Target Array
; int minNumberOperations(int* target, int targetSize)
;
; 答案 = target[0] + Σ max(0, target[i] - target[i-1])。

section .text
global minNumberOperations
minNumberOperations:
    push    rbx
    push    r12
    mov     rbx, rdi
    mov     r12d, esi
    mov     eax, [rbx]
    mov     r8d, eax                 ; 答案
    mov     r9d, eax                 ; 前一个值
    mov     ecx, 1
.l:
    cmp     ecx, r12d
    jge     .dn
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    sub     edx, r9d
    jle     .nx
    add     r8d, edx
.nx:
    movsxd  rax, ecx
    mov     r9d, [rbx + rax*4]
    inc     ecx
    jmp     .l
.dn:
    mov     eax, r8d
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
