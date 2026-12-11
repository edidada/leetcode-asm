; LeetCode 2099. Find Subsequence of Length K With the Largest Sum
; int* maxSubsequence(int* nums, int numsSize, int k, int* returnSize)
;
; 取值最大的前 k 个（记住原下标），再按原顺序输出。

section .bss
val99: resd 1005
idx99: resd 1005
flg99: resb 1005
out99: resd 1005

section .text
global maxSubsequence
maxSubsequence:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                 ; nums
    mov     r12d, esi                ; n
    mov     r13d, edx                ; k
    mov     r14, rcx                 ; returnSize

    lea     r15, [rel val99]
    lea     r8, [rel idx99]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    mov     [r15 + rax*4], edx
    mov     [r8 + rax*4], ecx
    inc     ecx
    jmp     .cp
.cpd:
    mov     ecx, 1
.ins:
    cmp     ecx, r12d
    jge     .insd
    movsxd  rax, ecx
    mov     r9d, [r15 + rax*4]
    mov     r10d, [r8 + rax*4]
    mov     r11d, ecx
    dec     r11d
.sh:
    test    r11d, r11d
    js      .shd
    movsxd  rdx, r11d
    mov     eax, [r15 + rdx*4]
    cmp     eax, r9d
    jge     .shd
    mov     [r15 + rdx*4 + 4], eax
    mov     eax, [r8 + rdx*4]
    mov     [r8 + rdx*4 + 4], eax
    dec     r11d
    jmp     .sh
.shd:
    mov     eax, r11d
    inc     eax
    cdqe
    mov     [r15 + rax*4], r9d
    mov     [r8 + rax*4], r10d
    inc     ecx
    jmp     .ins
.insd:
    lea     r9, [rel flg99]
    xor     ecx, ecx
.clr:
    cmp     ecx, r12d
    jge     .clrd
    movsxd  rax, ecx
    mov     byte [r9 + rax], 0
    inc     ecx
    jmp     .clr
.clrd:
    xor     ecx, ecx
.mark:
    cmp     ecx, r13d
    jge     .markd
    movsxd  rax, ecx
    mov     eax, [r8 + rax*4]
    cdqe
    mov     byte [r9 + rax], 1
    inc     ecx
    jmp     .mark
.markd:
    lea     r10, [rel out99]
    xor     r11d, r11d
    xor     ecx, ecx
.emit:
    cmp     ecx, r12d
    jge     .emitd
    movsxd  rax, ecx
    cmp     byte [r9 + rax], 0
    je      .en
    mov     edx, [rbx + rax*4]
    movsxd  r11, r11d
    mov     [r10 + r11*4], edx
    inc     r11d
.en:
    inc     ecx
    jmp     .emit
.emitd:
    mov     [r14], r11d
    mov     rax, r10
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
