; LeetCode 40. Combination Sum II
; int **combinationSum2(int *candidates, int n, int target, int *returnSize, int **returnColumnSizes)

default rel

%define MAXRES 1024
%define MAXDEP 32

section .bss
align 8
cs2_a:    resd 64
cs2_n:    resd 1
cs2_cnt:  resd 1
cs2_path: resd MAXDEP
cs2_buf:  resd MAXRES * MAXDEP
cs2_out:  resq MAXRES
cs2_cols: resd MAXRES

section .text

; cs2_rec(edi = start, esi = rem, edx = depth)
cs2_rec:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx

    test    r13d, r13d
    jnz     .rec

    mov     eax, [rel cs2_cnt]
    imul    edx, eax, MAXDEP
    lea     rbx, [rel cs2_buf]
    movsxd  rdx, edx
    lea     rbx, [rbx + rdx*4]
    lea     r15, [rel cs2_path]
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
    mov     eax, [rel cs2_cnt]
    lea     rdx, [rel cs2_out]
    movsxd  rcx, eax
    mov     [rdx + rcx*8], rbx
    lea     rdx, [rel cs2_cols]
    mov     [rdx + rcx*4], r14d
    inc     eax
    mov     [rel cs2_cnt], eax
    jmp     .done

.rec:
    mov     r15d, r12d
.i_loop:
    cmp     r15d, [rel cs2_n]
    jge     .done
    cmp     r15d, r12d
    je      .nodup
    lea     rax, [rel cs2_a]
    movsxd  rcx, r15d
    mov     edx, [rax + rcx*4]
    cmp     edx, [rax + rcx*4 - 4]
    je      .i_next
.nodup:
    lea     rax, [rel cs2_a]
    movsxd  rcx, r15d
    mov     ebx, [rax + rcx*4]
    cmp     ebx, r13d
    jg      .done
    lea     rax, [rel cs2_path]
    movsxd  rcx, r14d
    mov     [rax + rcx*4], ebx
    mov     edi, r15d
    inc     edi
    mov     esi, r13d
    sub     esi, ebx
    mov     edx, r14d
    inc     edx
    call    cs2_rec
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

global combinationSum2
combinationSum2:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     r12d, esi
    mov     r13d, edx
    mov     r14, rcx
    mov     [rsp], r8
    mov     [rel cs2_n], r12d
    mov     dword [rel cs2_cnt], 0

    lea     rbx, [rel cs2_a]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cp_done
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .cp
.cp_done:
    mov     ecx, 1
.is_i:
    cmp     ecx, r12d
    jge     .sorted
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    mov     r10d, ecx
    dec     r10d
.is_j:
    test    r10d, r10d
    js      .is_put
    movsxd  rax, r10d
    mov     r11d, [rbx + rax*4]
    cmp     r11d, edx
    jle     .is_put
    mov     [rbx + rax*4 + 4], r11d
    dec     r10d
    jmp     .is_j
.is_put:
    movsxd  rax, r10d
    mov     [rbx + rax*4 + 4], edx
    inc     ecx
    jmp     .is_i
.sorted:
    xor     edi, edi
    mov     esi, r13d
    xor     edx, edx
    call    cs2_rec

    mov     eax, [rel cs2_cnt]
    mov     [r14], eax
    mov     rcx, [rsp]
    lea     rax, [rel cs2_cols]
    mov     [rcx], rax
    lea     rax, [rel cs2_out]

    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
