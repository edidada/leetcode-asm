; LeetCode 3356. Zero Array Transformation II
; int minZeroArray(int *nums, int numsSize, int **queries,
;                  int queriesSize, int *queriesColSize)
; 前 k 个查询是否足够具有单调性，因此二分答案 k。
; 判定函数用差分数组统计覆盖次数，与 nums 比较。
;
; System V AMD64 ABI: rdi = nums, esi = n, rdx = queries,
;                     ecx = queriesSize, r8 = queriesColSize

default rel

section .bss
align 4
zq_diff:
    resd 100005

section .text
global minZeroArray
minZeroArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14, rdx                ; queries
    mov     r15d, ecx               ; queriesSize
    lea     rbx, [rel zq_diff]

    ; 先判断所有查询是否足够
    mov     rdi, r12
    mov     esi, r13d
    mov     rdx, r14
    mov     ecx, r15d
    mov     r8, rbx
    call    zq_check
    test    eax, eax
    jz      .negative

    ; 二分最小的可行 k
    xor     ebp, ebp                ; lo = 0
    mov     dword [rsp], r15d       ; hi = queriesSize
.bsearch:
    cmp     ebp, dword [rsp]
    jge     .bsearch_done
    mov     eax, ebp
    add     eax, dword [rsp]
    shr     eax, 1
    mov     dword [rsp + 4], eax    ; mid

    mov     rdi, r12
    mov     esi, r13d
    mov     rdx, r14
    mov     ecx, eax
    mov     r8, rbx
    call    zq_check
    test    eax, eax
    jz      .go_right
    mov     eax, dword [rsp + 4]
    mov     dword [rsp], eax
    jmp     .bsearch
.go_right:
    mov     eax, dword [rsp + 4]
    inc     eax
    mov     ebp, eax
    jmp     .bsearch
.bsearch_done:
    mov     eax, ebp
    jmp     .ret

.negative:
    mov     eax, -1
.ret:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; bool zq_check(int *nums, int n, int **queries, int k, int *diff)
; rdi = nums, esi = n, rdx = queries, ecx = k, r8 = diff
zq_check:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     r15d, ecx
    mov     rbx, r8

    ; 清空差分数组 0..n
    mov     rdi, rbx
    xor     eax, eax
    lea     ecx, [r13 + 1]
    rep stosd

    xor     r8d, r8d
.q_loop:
    cmp     r8d, r15d
    jge     .q_done
    mov     rax, qword [r14 + r8*8]
    mov     ecx, dword [rax]
    mov     edx, dword [rax + 4]
    inc     dword [rbx + rcx*4]
    inc     edx
    dec     dword [rbx + rdx*4]
    inc     r8d
    jmp     .q_loop
.q_done:

    xor     ecx, ecx
    xor     edx, edx
.check:
    cmp     edx, r13d
    jge     .ok
    add     ecx, dword [rbx + rdx*4]
    cmp     ecx, dword [r12 + rdx*4]
    jl      .fail
    inc     edx
    jmp     .check
.ok:
    mov     eax, 1
    jmp     .ret
.fail:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
