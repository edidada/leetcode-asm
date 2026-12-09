; LeetCode 985. Sum of Even Numbers After Queries
; int *sumEvenAfterQueries(int *nums, int numsSize, int **queries, int queriesSize,
;                          int *queriesColSize, int *returnSize)
; 维护偶数元素之和：每次先把旧值的偶数贡献减掉，改完再把新值的偶数贡献加上。
;
; System V AMD64 ABI:
;   rdi = nums, esi = numsSize, rdx = queries, ecx = queriesSize
;   r8  = queriesColSize, r9 = returnSize

default rel

section .bss
align 8
seq_ans:    resd 10005

section .text
global sumEvenAfterQueries
sumEvenAfterQueries:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; numsSize
    mov     r14, rdx                ; queries
    mov     r15d, ecx               ; queriesSize
    lea     rbx, [rel seq_ans]

    ; 初始偶数之和
    xor     r10d, r10d              ; sum
    xor     ecx, ecx
.suminit:
    cmp     ecx, r13d
    jge     .loopinit
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    test    dl, 1
    jnz     .sumnext
    add     r10d, edx
.sumnext:
    inc     ecx
    jmp     .suminit

.loopinit:
    xor     ecx, ecx                ; 查询下标
.loop:
    cmp     ecx, r15d
    jge     .done
    movsxd  rax, ecx
    mov     rdx, [r14 + rax*8]      ; [val, idx]
    mov     r11d, [rdx + 4]         ; idx
    mov     esi, [r12 + r11*4]      ; 旧值
    test    sil, 1
    jnz     .oddold
    sub     r10d, esi
.oddold:
    add     esi, [rdx]              ; 新值
    mov     [r12 + r11*4], esi
    test    sil, 1
    jnz     .oddnew
    add     r10d, esi
.oddnew:
    movsxd  rax, ecx
    mov     [rbx + rax*4], r10d
    inc     ecx
    jmp     .loop

.done:
    mov     rax, r9
    mov     [rax], r15d
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits