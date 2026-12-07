; LeetCode 2305. Fair Distribution of Cookies
; int distributeCookies(int *cookies, int cookiesSize, int k)
; 回溯把每块饼干分给某个孩子，维护每个孩子当前分到的总量以及全局最小化的最大值。
;
; System V AMD64 ABI: rdi = cookies, esi = cookiesSize, edx = k

default rel

section .bss
align 4
dc_sums: resd 8
dc_best: resd 1

section .text
; 参数：rdi = cookies, esi = n, edx = k, ecx = index, r8d = current max
dc_dfs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15d, ecx
    mov     ebx, r8d

    cmp     r15d, r13d
    jge     .leaf

    xor     ebp, ebp                ; child
.child_loop:
    cmp     ebp, r14d
    jge     .done

    lea     r11, [rel dc_sums]
    mov     eax, dword [r11 + rbp*4]
    mov     edx, dword [r12 + r15*4]
    add     eax, edx
    mov     r10d, ebx
    cmp     eax, r10d
    jle     .no_new_max
    mov     r10d, eax
.no_new_max:
    cmp     r10d, dword [rel dc_best]
    jge     .next_child

    mov     dword [r11 + rbp*4], eax
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, r14d
    lea     ecx, [r15 + 1]
    mov     r8d, r10d
    call    dc_dfs

    lea     r11, [rel dc_sums]
    mov     eax, dword [r11 + rbp*4]
    mov     edx, dword [r12 + r15*4]
    sub     eax, edx
    mov     dword [r11 + rbp*4], eax

.next_child:
    inc     ebp
    jmp     .child_loop

.leaf:
    cmp     ebx, dword [rel dc_best]
    jge     .done
    mov     dword [rel dc_best], ebx

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global distributeCookies
distributeCookies:
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx

    lea     rdi, [rel dc_sums]
    xor     eax, eax
    mov     ecx, r14d
    rep stosd
    mov     dword [rel dc_best], 0x7fffffff

    mov     rdi, r12
    mov     esi, r13d
    mov     edx, r14d
    xor     ecx, ecx
    xor     r8d, r8d
    call    dc_dfs
    mov     eax, dword [rel dc_best]

    pop     r14
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
