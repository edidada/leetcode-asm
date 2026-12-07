; LeetCode 96. Unique Binary Search Trees
; int numTrees(int n)
; 卡特兰数 DP（内部 64 位累加）。
;
; System V AMD64 ABI: edi = n

default rel

section .bss
align 8
nt_dp:
    resq 32

section .text
global numTrees
numTrees:
    lea     r8, [rel nt_dp]
    mov     qword [r8], 1
    mov     ecx, 1
.i:
    cmp     ecx, edi
    jg      .done
    xor     r9, r9
    xor     edx, edx
.j:
    cmp     edx, ecx
    jge     .store
    mov     rax, qword [r8 + rdx * 8]
    mov     r10d, ecx
    dec     r10d
    sub     r10d, edx
    imul    rax, qword [r8 + r10 * 8]
    add     r9, rax
    inc     edx
    jmp     .j
.store:
    mov     qword [r8 + rcx * 8], r9
    inc     ecx
    jmp     .i
.done:
    mov     eax, dword [r8 + rdi * 8]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
