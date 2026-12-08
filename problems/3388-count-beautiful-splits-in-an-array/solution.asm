; LeetCode 3388. Count Beautiful Splits in an Array
; int beautifulSplits(int *nums, int numsSize)
; 枚举切点 i < j，分别检查：
;   1) nums[0..i] 是 nums[i+1..j] 的前缀；
;   2) nums[i+1..j] 是 nums[j+1..] 的前缀。
; 第二种检查用滚动 DP 求 lcp：lcp(s, m) = 1 + lcp(s+1, m+1)（字符相等时）。
; 行只保留两行（uint16），从右向左逐行计算。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 2
bs_rowa:
    resw 10005
bs_rowb:
    resw 10005

section .text
global beautifulSplits
beautifulSplits:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, esi                   ; n
    xor     eax, eax
    cmp     r12d, 3
    jl      .out

    ; 清空两行缓冲区（含下标 n 的哨兵 0）
    lea     r14, [rel bs_rowa]
    lea     r15, [rel bs_rowb]
    xor     ecx, ecx
.clear:
    cmp     ecx, r12d
    jg      .clear_done
    mov     word [r14 + rcx * 2], 0
    mov     word [r15 + rcx * 2], 0
    inc     ecx
    jmp     .clear
.clear_done:
    xor     r13d, r13d                  ; 答案计数
    mov     ebx, r12d
    sub     ebx, 3                      ; i = n - 3
.i_loop:
    test    ebx, ebx
    js      .done
    lea     r8d, [rbx + 1]              ; s = i + 1
    ; 计算 row_s[m]（m > s），读 row_{s+1}，写到 r14
    mov     ecx, r12d
    dec     ecx                         ; m = n - 1
.row_loop:
    lea     eax, [r8 + 1]
    cmp     ecx, eax
    jl      .row_done
    mov     edx, dword [rdi + r8 * 4]
    cmp     edx, dword [rdi + rcx * 4]
    jne     .row_zero
    lea     eax, [rcx + 1]
    movzx   edx, word [r15 + rax * 2]
    inc     edx
    mov     word [r14 + rcx * 2], dx
    jmp     .row_next
.row_zero:
    mov     word [r14 + rcx * 2], 0
.row_next:
    dec     ecx
    jmp     .row_loop
.row_done:
    ; 条件 1：nums[0..i] == nums[s..s+i]，需要 2i+2 <= n
    mov     r10d, 0                     ; flag
    lea     eax, [rbx + rbx + 2]
    cmp     eax, r12d
    jg      .c1_done
    mov     r10d, 1
    xor     r9d, r9d
.c1_loop:
    cmp     r9d, ebx
    jg      .c1_done
    mov     eax, dword [rdi + r9 * 4]
    lea     edx, [r8 + r9]
    cmp     eax, dword [rdi + rdx * 4]
    jne     .c1_fail
    inc     r9d
    jmp     .c1_loop
.c1_fail:
    xor     r10d, r10d
.c1_done:
    ; 枚举 j
    lea     ebp, [rbx + 1]
.j_loop:
    mov     eax, r12d
    sub     eax, 2
    cmp     ebp, eax
    jg      .i_next
    test    r10d, r10d
    jz      .chk2
    lea     eax, [rbx + rbx + 1]
    cmp     ebp, eax
    jge     .hit
.chk2:
    mov     eax, ebp
    sub     eax, ebx                    ; len2 = j - i
    mov     ecx, r12d
    dec     ecx
    sub     ecx, ebp                    ; len3 = n - 1 - j
    cmp     eax, ecx
    jg      .j_next
    lea     edx, [rbp + 1]
    movzx   edx, word [r14 + rdx * 2]
    cmp     edx, eax
    jl      .j_next
.hit:
    inc     r13d
.j_next:
    inc     ebp
    jmp     .j_loop
.i_next:
    xchg    r14, r15
    dec     ebx
    jmp     .i_loop
.done:
    mov     eax, r13d
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
