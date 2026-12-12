; LeetCode 39. Combination Sum
; int **combinationSum(int *candidates, int candidatesSize, int target,
;                      int *returnSize, int **returnColumnSizes)
;
; 回溯 DFS(start, rem, depth)：从 start 开始枚举候选数（可重复选同一个），
; rem 归零时把当前路径拷进静态缓冲 cs_buf 并记列宽。候选数互不相同，无需去重。
;
; System V AMD64 ABI: rdi = candidates, esi = n, edx = target,
;                    rcx = returnSize, r8 = returnColumnSizes

default rel

%define MAXRES 1024
%define MAXDEP 24

section .bss
align 8
cs_cand:  resd 64
cs_n:     resd 1
cs_tgt:   resd 1
cs_cnt:   resd 1
cs_path:  resd MAXDEP
cs_buf:   resd MAXRES * MAXDEP
cs_out:   resq MAXRES
cs_cols:  resd MAXRES

section .text

; cs_rec(edi = start, esi = rem, edx = depth)
cs_rec:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; start
    mov     r13d, esi               ; rem
    mov     r14d, edx               ; depth

    test    r13d, r13d
    jnz     .recurse

    mov     eax, [rel cs_cnt]
    imul    edx, eax, MAXDEP
    lea     rbx, [rel cs_buf]
    movsxd  rdx, edx
    lea     rbx, [rbx + rdx*4]
    lea     r15, [rel cs_path]
    xor     ecx, ecx
.cp:
    cmp     ecx, r14d
    jge     .cp_done
    movsxd  rax, ecx
    mov     edx, [r15 + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .cp
.cp_done:
    mov     eax, [rel cs_cnt]
    lea     rdx, [rel cs_out]
    movsxd  rcx, eax
    mov     [rdx + rcx*8], rbx
    lea     rdx, [rel cs_cols]
    mov     [rdx + rcx*4], r14d
    inc     eax
    mov     [rel cs_cnt], eax
    jmp     .done

.recurse:
    mov     r15d, r12d              ; i
.i_loop:
    cmp     r15d, [rel cs_n]
    jge     .done
    lea     rax, [rel cs_cand]
    movsxd  rcx, r15d
    mov     ebx, [rax + rcx*4]
    cmp     ebx, r13d
    jg      .i_next                 ; 候选数比剩余值大，跳过（候选未排序）
    movsxd  rax, r14d
    lea     rcx, [rel cs_path]
    mov     [rcx + rax*4], ebx
    mov     edi, r15d
    mov     esi, r13d
    sub     esi, ebx
    mov     edx, r14d
    inc     edx
    call    cs_rec
.i_next:
    inc     r15d
    jmp     .i_loop

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global combinationSum
combinationSum:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; candidates
    mov     r13d, esi               ; n
    mov     r14d, edx               ; target
    mov     r15, rcx                ; returnSize
    mov     [rsp], r8               ; returnColumnSizes

    mov     [rel cs_n], r13d
    mov     [rel cs_tgt], r14d
    mov     dword [rel cs_cnt], 0
    lea     rbx, [rel cs_cand]
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cp_done
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .cp
.cp_done:

    xor     edi, edi
    mov     esi, r14d
    xor     edx, edx
    call    cs_rec

    mov     eax, [rel cs_cnt]
    mov     [r15], eax
    mov     rcx, [rsp]
    lea     rax, [rel cs_cols]
    mov     [rcx], rax
    lea     rax, [rel cs_out]

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
