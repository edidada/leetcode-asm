; LeetCode 18. 4Sum
; int **fourSum(int *nums, int numsSize, int target, int *returnSize, int **returnColumnSizes)
;
; 拷贝后插入排序，双重循环固定 i / j，再用 k / l 双指针夹逼；四处都跳过重复值。
; 四数和用 64 位累加（元素最大 1e9，四数之和会溢出 32 位）。
; 结果写进静态缓冲 fs_buf，out[idx] 指向缓冲内 4 个 int。
;
; System V AMD64 ABI: rdi = nums, esi = n, edx = target,
;                    rcx = returnSize, r8 = returnColumnSizes

default rel

%define MAXN 200
%define MAXRES 2048

section .bss
align 8
fs_a:    resd MAXN
fs_buf:  resd MAXRES * 4
fs_out:  resq MAXRES
fs_cols: resd MAXRES
fs_cnt:  resd 1

section .text

global fourSum
fourSum:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    movsxd  r14, edx                ; target（64 位）
    mov     r15, rcx                ; returnSize
    mov     [rsp], r8               ; returnColumnSizes
    mov     dword [rel fs_cnt], 0

    lea     rbx, [rel fs_a]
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
    mov     ecx, 1
.is_i:
    cmp     ecx, r13d
    jge     .is_done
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
.is_done:

    xor     r8d, r8d                ; i
.i_loop:
    mov     eax, r13d
    sub     eax, 3
    cmp     r8d, eax
    jge     .done
    test    r8d, r8d
    jz      .i_go
    movsxd  rax, r8d
    mov     edx, [rbx + rax*4]
    cmp     edx, [rbx + rax*4 - 4]
    je      .i_next
.i_go:
    mov     r9d, r8d
    inc     r9d                     ; j
.j_loop:
    mov     eax, r13d
    sub     eax, 2
    cmp     r9d, eax
    jge     .i_next
    mov     eax, r8d
    inc     eax
    cmp     r9d, eax
    je      .j_go
    movsxd  rax, r9d
    mov     edx, [rbx + rax*4]
    cmp     edx, [rbx + rax*4 - 4]
    je      .j_next
.j_go:
    mov     r10d, r9d
    inc     r10d                    ; k
    mov     r11d, r13d
    dec     r11d                    ; l
.kl:
    cmp     r10d, r11d
    jge     .j_next
    movsxd  rax, r8d
    movsxd  rcx, r9d
    movsxd  rdx, r10d
    movsxd  rsi, r11d
    movsxd  rax, dword [rbx + rax*4]
    movsxd  rcx, dword [rbx + rcx*4]
    add     rax, rcx
    movsxd  rdx, dword [rbx + rdx*4]
    add     rax, rdx
    movsxd  rsi, dword [rbx + rsi*4]
    add     rax, rsi
    cmp     rax, r14
    jl      .inc_k
    jg      .dec_l

.emit:
    mov     eax, [rel fs_cnt]
    mov     edx, eax
    shl     edx, 2                  ; 4 * idx
    lea     rcx, [rel fs_buf]
    movsxd  rdx, edx
    lea     rcx, [rcx + rdx*4]
    movsxd  rax, r8d
    mov     edx, [rbx + rax*4]
    mov     [rcx], edx
    movsxd  rax, r9d
    mov     edx, [rbx + rax*4]
    mov     [rcx + 4], edx
    movsxd  rax, r10d
    mov     edx, [rbx + rax*4]
    mov     [rcx + 8], edx
    movsxd  rax, r11d
    mov     edx, [rbx + rax*4]
    mov     [rcx + 12], edx
    mov     eax, [rel fs_cnt]
    lea     rdx, [rel fs_out]
    movsxd  rsi, eax
    mov     [rdx + rsi*8], rcx
    lea     rdx, [rel fs_cols]
    mov     dword [rdx + rsi*4], 4
    inc     eax
    mov     [rel fs_cnt], eax

    inc     r10d
    dec     r11d
.sk_k:
    cmp     r10d, r11d
    jge     .j_next
    movsxd  rax, r10d
    mov     edx, [rbx + rax*4]
    cmp     edx, [rbx + rax*4 - 4]
    jne     .sk_l
    inc     r10d
    jmp     .sk_k
.sk_l:
    movsxd  rax, r11d
    mov     edx, [rbx + rax*4]
    cmp     edx, [rbx + rax*4 + 4]
    jne     .kl
    dec     r11d
    jmp     .sk_l

.inc_k:
    inc     r10d
    jmp     .kl
.dec_l:
    dec     r11d
    jmp     .kl
.j_next:
    inc     r9d
    jmp     .j_loop
.i_next:
    inc     r8d
    jmp     .i_loop

.done:
    mov     eax, [rel fs_cnt]
    mov     [r15], eax
    mov     rcx, [rsp]
    lea     rax, [rel fs_cols]
    mov     [rcx], rax
    lea     rax, [rel fs_out]

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
