; LeetCode 2389. Longest Subsequence With Limited Sum
; int *answerQueries(int *nums, int numsSize, int *queries, int queriesSize, int *returnSize)
; nums 升序排序后做前缀和，每个查询在前缀和上二分出不超过查询值的最大长度。
;
; System V AMD64 ABI

default rel

section .bss
align 8
aq_pref:
    resq 100002
aq_res:
    resd 100002

section .text
global answerQueries
answerQueries:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx
    mov     r14d, ecx
    mov     r15, r8
    mov     rdi, rbx
    mov     esi, r12d
    call    sort_int
    lea     rbp, [rel aq_pref]
    mov     qword [rbp], 0
    xor     ecx, ecx
    xor     rax, rax
.build:
    cmp     ecx, r12d
    jge     .build_done
    movsxd  rdx, dword [rbx + rcx * 4]
    add     rax, rdx
    inc     ecx
    mov     qword [rbp + rcx * 8], rax
    jmp     .build
.build_done:
    mov     dword [r15], r14d
    lea     r8, [rel aq_res]
    xor     ecx, ecx
.qloop:
    cmp     ecx, r14d
    jge     .done
    movsxd  rdx, dword [r13 + rcx * 4]
    xor     eax, eax
    mov     r9d, r12d
    inc     r9d
.bs:
    cmp     eax, r9d
    jge     .bs_done
    mov     r10d, eax
    add     r10d, r9d
    sar     r10d, 1
    cmp     qword [rbp + r10 * 8], rdx
    jle     .go_right
    mov     r9d, r10d
    jmp     .bs
.go_right:
    mov     eax, r10d
    inc     eax
    jmp     .bs
.bs_done:
    dec     eax
    mov     dword [r8 + rcx * 4], eax
    inc     ecx
    jmp     .qloop
.done:
    mov     rax, r8
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

sort_int:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx * 4]
    mov     edx, ecx
    dec     edx
.inner:
    cmp     edx, 0
    jl      .place
    mov     r8d, dword [rdi + rdx * 4]
    cmp     r8d, eax
    jle     .place
    mov     dword [rdi + rdx * 4 + 4], r8d
    dec     edx
    jmp     .inner
.place:
    mov     r9d, edx
    inc     r9d
    mov     dword [rdi + r9 * 4], eax
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
