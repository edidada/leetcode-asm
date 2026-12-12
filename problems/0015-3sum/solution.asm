; LeetCode 15. 3Sum
; int **threeSum(int *nums, int numsSize, int *returnSize, int **returnColumnSizes)
;
; 拷贝到 .bss 后插入排序，再固定 i、用双指针夹逼；i / l / r 三处都跳过重复值。
; 结果三元组写进静态缓冲 ts_buf，out[i] 直接指向缓冲内 3 个 int，cols[i] = 3。
;
; System V AMD64 ABI: rdi = nums, esi = n, rdx = returnSize, rcx = returnColumnSizes

default rel

%define MAXN 3000
%define MAXRES 4096

section .bss
align 8
ts_a:    resd MAXN
ts_buf:  resd MAXRES * 3
ts_out:  resq MAXRES
ts_cols: resd MAXRES
ts_cnt:  resd 1

section .text

global threeSum
threeSum:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14, rdx                ; returnSize
    mov     r15, rcx                ; returnColumnSizes
    mov     dword [rel ts_cnt], 0

    lea     rbx, [rel ts_a]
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
    mov     ecx, 1                  ; 插入排序
.is_i:
    cmp     ecx, r13d
    jge     .is_done
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]      ; key
    mov     r8d, ecx
    dec     r8d
.is_j:
    test    r8d, r8d
    js      .is_put
    movsxd  rax, r8d
    mov     r9d, [rbx + rax*4]
    cmp     r9d, edx
    jle     .is_put
    mov     [rbx + rax*4 + 4], r9d
    dec     r8d
    jmp     .is_j
.is_put:
    movsxd  rax, r8d
    mov     [rbx + rax*4 + 4], edx
    inc     ecx
    jmp     .is_i
.is_done:

    xor     r8d, r8d                ; i
.i_loop:
    mov     eax, r13d
    sub     eax, 2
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
    inc     r9d                     ; l
    mov     r10d, r13d
    dec     r10d                    ; r
.lr:
    cmp     r9d, r10d
    jge     .i_next
    movsxd  rax, r8d
    mov     edx, [rbx + rax*4]
    movsxd  rcx, r9d
    add     edx, [rbx + rcx*4]
    movsxd  r11, r10d
    add     edx, [rbx + r11*4]
    test    edx, edx
    jl      .inc_l
    jg      .dec_r

.emit:
    mov     eax, [rel ts_cnt]
    mov     edx, eax
    add     edx, edx
    add     edx, eax                ; 3 * idx
    lea     rcx, [rel ts_buf]
    movsxd  rdx, edx
    lea     rcx, [rcx + rdx*4]
    movsxd  rax, r8d
    mov     r11d, [rbx + rax*4]
    mov     [rcx], r11d
    movsxd  rax, r9d
    mov     r11d, [rbx + rax*4]
    mov     [rcx + 4], r11d
    movsxd  rax, r10d
    mov     r11d, [rbx + rax*4]
    mov     [rcx + 8], r11d
    mov     eax, [rel ts_cnt]
    lea     rdx, [rel ts_out]
    movsxd  r11, eax
    mov     [rdx + r11*8], rcx
    lea     rdx, [rel ts_cols]
    mov     dword [rdx + r11*4], 3
    inc     eax
    mov     [rel ts_cnt], eax

    inc     r9d
    dec     r10d
.sk_l:
    cmp     r9d, r10d
    jge     .i_next
    movsxd  rax, r9d
    mov     edx, [rbx + rax*4]
    cmp     edx, [rbx + rax*4 - 4]
    jne     .sk_r
    inc     r9d
    jmp     .sk_l
.sk_r:
    movsxd  rax, r10d
    mov     edx, [rbx + rax*4]
    cmp     edx, [rbx + rax*4 + 4]
    jne     .lr
    dec     r10d
    jmp     .sk_r

.inc_l:
    inc     r9d
    jmp     .lr
.dec_r:
    dec     r10d
    jmp     .lr
.i_next:
    inc     r8d
    jmp     .i_loop

.done:
    mov     eax, [rel ts_cnt]
    mov     [r14], eax
    lea     rax, [rel ts_cols]
    mov     [r15], rax
    lea     rax, [rel ts_out]

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
