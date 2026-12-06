; LeetCode 2155. All Divisions With the Highest Score of a Binary Array
; int *maxScoreIndices(int *nums, int numsSize, int *returnSize)
; score(i) = 左侧 0 的个数 + 右侧 1 的个数。
; 先求最大分数，再收集所有取得最大分数的下标。

default rel

section .bss
align 4
score_result:
    resd 100001

section .text
global maxScoreIndices
maxScoreIndices:
    push    rbx
    push    r12

    xor     r8d, r8d                ; 1 的总数
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .pass1_init
    add     r8d, dword [rdi + rcx*4]
    inc     ecx
    jmp     .count

.pass1_init:
    xor     r9d, r9d                ; 左侧 0 的个数
    xor     r10d, r10d              ; 左侧 1 的个数
    mov     r11d, -1                ; 最大分数
    xor     ecx, ecx

.pass1:
    cmp     ecx, esi
    jg      .pass1_done
    mov     eax, r8d
    sub     eax, r10d               ; 右侧 1 = 总数 - 左侧 1
    add     eax, r9d
    cmp     eax, r11d
    cmovg   r11d, eax

    cmp     ecx, esi
    jge     .pass1_done
    mov     eax, dword [rdi + rcx*4]
    test    eax, eax
    jnz     .one
    inc     r9d
    jmp     .pass1_next
.one:
    inc     r10d
.pass1_next:
    inc     ecx
    jmp     .pass1

.pass1_done:
    lea     rbx, [rel score_result]
    xor     r9d, r9d
    xor     r10d, r10d
    xor     r12d, r12d              ; 结果个数
    xor     ecx, ecx

.pass2:
    cmp     ecx, esi
    jg      .pass2_done
    mov     eax, r8d
    sub     eax, r10d
    add     eax, r9d
    cmp     eax, r11d
    jne     .pass2_next
    mov     dword [rbx + r12*4], ecx
    inc     r12d

.pass2_next:
    cmp     ecx, esi
    jge     .pass2_done
    mov     eax, dword [rdi + rcx*4]
    test    eax, eax
    jnz     .p2_one
    inc     r9d
    jmp     .p2_inc
.p2_one:
    inc     r10d
.p2_inc:
    inc     ecx
    jmp     .pass2

.pass2_done:
    mov     dword [rdx], r12d
    mov     rax, rbx
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
