; LeetCode 347. Top K Frequent Elements
; int *topKFrequent(int *nums, int n, int k, int *returnSize)
; 哈希统计 + 选择 Top K。
;
; System V AMD64 ABI: rdi = nums, esi = n, edx = k, rcx = returnSize

default rel

section .bss
align 16
tk_keys:
    resd 262144
tk_cnt:
    resd 262144
tk_used:
    resb 262144
tk_vals:
    resd 262144
tk_freq:
    resd 262144
tk_res:
    resd 262144

section .text
global topKFrequent
topKFrequent:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15, rcx
    lea     rbx, [rel tk_used]
    lea     rbp, [rel tk_keys]
    mov     rdi, rbx
    xor     eax, eax
    mov     ecx, 262144
    rep stosb
    xor     ecx, ecx
.insert_loop:
    cmp     ecx, r13d
    jge     .gather
    mov     edx, dword [r12 + rcx * 4]
    mov     r11d, 2654435761
    mov     eax, edx
    imul    eax, r11d
    shr     eax, 14
    mov     r10d, eax
.probe:
    cmp     byte [rbx + r10], 0
    je      .new
    cmp     dword [rbp + r10 * 4], edx
    je      .bump
    inc     r10d
    and     r10d, 262143
    jmp     .probe
.new:
    mov     byte [rbx + r10], 1
    mov     dword [rbp + r10 * 4], edx
    lea     rax, [rel tk_cnt]
    mov     dword [rax + r10 * 4], 1
    jmp     .next
.bump:
    lea     rax, [rel tk_cnt]
    inc     dword [rax + r10 * 4]
.next:
    inc     ecx
    jmp     .insert_loop
.gather:
    lea     r8, [rel tk_vals]
    lea     r9, [rel tk_freq]
    lea     rsi, [rel tk_cnt]
    xor     r10d, r10d
    xor     r11d, r11d
.g_loop:
    cmp     r10d, 262144
    jge     .select_setup
    cmp     byte [rbx + r10], 0
    je      .g_next
    mov     eax, dword [rbp + r10 * 4]
    mov     dword [r8 + r11 * 4], eax
    mov     eax, dword [rsi + r10 * 4]
    mov     dword [r9 + r11 * 4], eax
    inc     r11d
.g_next:
    inc     r10d
    jmp     .g_loop
.select_setup:
    lea     r8, [rel tk_res]
    xor     ebx, ebx
    xor     ebp, ebp
.round:
    cmp     ebp, r14d
    jge     .done
    xor     eax, eax
    mov     edx, -1
    mov     esi, -1
.find:
    cmp     eax, r11d
    jge     .take
    mov     edi, dword [r9 + rax * 4]
    cmp     edi, esi
    jle     .f_next
    mov     esi, edi
    mov     edx, eax
.f_next:
    inc     eax
    jmp     .find
.take:
    lea     rcx, [rel tk_vals]
    mov     eax, dword [rcx + rdx * 4]
    mov     dword [r8 + rbx * 4], eax
    inc     ebx
    mov     dword [r9 + rdx * 4], -1
    inc     ebp
    jmp     .round
.done:
    mov     dword [r15], ebx
    mov     rax, r8
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
