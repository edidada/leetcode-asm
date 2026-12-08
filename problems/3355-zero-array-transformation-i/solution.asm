; LeetCode 3355. Zero Array Transformation I
; bool isZeroArray(int *nums, int numsSize, int **queries,
;                  int queriesSize, int *queriesColSize)
; 每个查询 [l, r] 可以把它覆盖的任意下标减 1。因此只需统计每个下标被多少个
; 查询覆盖；覆盖次数 >= nums[i] 即可把 nums[i] 减到 0。差分数组实现。
;
; System V AMD64 ABI: rdi = nums, esi = n, rdx = queries, ecx = m

default rel

section .bss
align 4
za_diff:
    resd 100005

section .text
global isZeroArray
isZeroArray:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14, rdx                ; queries
    mov     r15d, ecx               ; queriesSize
    lea     rbx, [rel za_diff]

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

    xor     ecx, ecx                ; 当前覆盖次数
    xor     edx, edx                ; i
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
