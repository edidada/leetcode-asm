; LeetCode 3288. Length of the Longest Increasing Path
; int maxPathLength(int **coordinates, int coordinatesSize,
;                   int *coordinatesColSize, int k)
; 按 x 升序排序，O(n^2) 求以每个点结尾/开头的严格递增链长；
; 过锚点 k 的最长链 = f[k] + g[k] - 1。
;
; System V AMD64 ABI: rdi = coordinates, esi = coordinatesSize,
;                     rdx = coordinatesColSize, ecx = k, 返回值 eax

default rel

section .bss
align 16
lp_x:  resd 100000
lp_y:  resd 100000
lp_id: resd 100000
lp_f:  resd 100000
lp_g:  resd 100000
lp_n:  resd 1
lp_k:  resd 1

section .text

; eax = 1 当且仅当 (x[i],y[i]) 排序后应排在 (x[j],y[j]) 之后
lp_greater:
    lea     r8, [rel lp_x]
    movsxd  r9, edi
    movsxd  r10, esi
    mov     eax, dword [r8 + r9*4]
    cmp     eax, dword [r8 + r10*4]
    jg      .yes
    jl      .no
    lea     r8, [rel lp_y]
    mov     eax, dword [r8 + r9*4]
    cmp     eax, dword [r8 + r10*4]
    jg      .yes
.no:
    xor     eax, eax
    ret
.yes:
    mov     eax, 1
    ret

; 大顶堆下滤（排序键 x 升序、y 升序）：edi = root, esi = end
sift_lp:
    push    rbx
    push    r12
    push    r13
    mov     r12d, edi
    mov     r13d, esi
.loop:
    lea     ebx, [r12 + r12 + 1]
    cmp     ebx, r13d
    jg      .done
    lea     eax, [rbx + 1]
    cmp     eax, r13d
    jg      .have
    mov     edi, eax
    mov     esi, ebx
    call    lp_greater
    test    eax, eax
    jz      .have
    inc     ebx
.have:
    mov     edi, ebx
    mov     esi, r12d
    call    lp_greater
    test    eax, eax
    jz      .done
    lea     r8, [rel lp_x]
    lea     r9, [rel lp_y]
    lea     r10, [rel lp_id]
    movsxd  rdi, r12d
    movsxd  rsi, ebx
    mov     eax, dword [r8 + rdi*4]
    mov     ecx, dword [r8 + rsi*4]
    mov     dword [r8 + rdi*4], ecx
    mov     dword [r8 + rsi*4], eax
    mov     eax, dword [r9 + rdi*4]
    mov     ecx, dword [r9 + rsi*4]
    mov     dword [r9 + rdi*4], ecx
    mov     dword [r9 + rsi*4], eax
    mov     eax, dword [r10 + rdi*4]
    mov     ecx, dword [r10 + rsi*4]
    mov     dword [r10 + rdi*4], ecx
    mov     dword [r10 + rsi*4], eax
    mov     r12d, ebx
    jmp     .loop
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

global maxPathLength
maxPathLength:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; coordinates
    mov     r13d, esi               ; n
    mov     dword [rel lp_n], esi
    mov     dword [rel lp_k], ecx
    cmp     r13d, 1
    jle     .one

    lea     rdi, [rel lp_x]
    lea     r8, [rel lp_y]
    lea     r9, [rel lp_id]
    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .copied
    mov     rax, qword [r12 + rcx*8]
    mov     edx, dword [rax]
    mov     dword [rdi + rcx*4], edx
    mov     edx, dword [rax + 4]
    mov     dword [r8 + rcx*4], edx
    mov     dword [r9 + rcx*4], ecx
    inc     ecx
    jmp     .copy
.copied:

    lea     rdi, [rel lp_f]
    xor     eax, eax
    mov     ecx, r13d
    rep stosd
    lea     rdi, [rel lp_g]
    xor     eax, eax
    mov     ecx, r13d
    rep stosd

    ; heapsort
    mov     r15d, r13d
    sub     r15d, 2
    sar     r15d, 1
.build:
    test    r15d, r15d
    js      .bd
    mov     edi, r15d
    lea     esi, [r13 - 1]
    call    sift_lp
    dec     r15d
    jmp     .build
.bd:
    mov     r15d, r13d
    dec     r15d
.ext:
    test    r15d, r15d
    jle     .sorted
    lea     r8, [rel lp_x]
    lea     r9, [rel lp_y]
    lea     r10, [rel lp_id]
    movsxd  rax, r15d
    xor     ecx, ecx
    mov     edx, dword [r8]
    mov     esi, dword [r8 + rax*4]
    mov     dword [r8], esi
    mov     dword [r8 + rax*4], edx
    mov     edx, dword [r9]
    mov     esi, dword [r9 + rax*4]
    mov     dword [r9], esi
    mov     dword [r9 + rax*4], edx
    mov     edx, dword [r10]
    mov     esi, dword [r10 + rax*4]
    mov     dword [r10], esi
    mov     dword [r10 + rax*4], edx
    dec     r15d
    xor     edi, edi
    mov     esi, r15d
    call    sift_lp
    jmp     .ext
.sorted:

    lea     rbx, [rel lp_x]
    lea     rbp, [rel lp_y]

    ; f：以 i 结尾的最长严格递增链
    lea     r12, [rel lp_f]
    xor     r14d, r14d
.f_outer:
    cmp     r14d, dword [rel lp_n]
    jge     .f_done
    mov     r10d, 1
    xor     r15d, r15d
.f_inner:
    cmp     r15d, r14d
    jge     .f_store
    movsxd  rax, r15d
    movsxd  rcx, r14d
    mov     edx, dword [rbx + rax*4]
    cmp     edx, dword [rbx + rcx*4]
    jge     .f_next
    mov     edx, dword [rbp + rax*4]
    cmp     edx, dword [rbp + rcx*4]
    jge     .f_next
    mov     edx, dword [r12 + rax*4]
    inc     edx
    cmp     edx, r10d
    jle     .f_next
    mov     r10d, edx
.f_next:
    inc     r15d
    jmp     .f_inner
.f_store:
    movsxd  rax, r14d
    mov     dword [r12 + rax*4], r10d
    inc     r14d
    jmp     .f_outer
.f_done:

    ; g：从 i 开始的最长严格递增链
    lea     r13, [rel lp_g]
    mov     r14d, dword [rel lp_n]
    dec     r14d
.g_outer:
    test    r14d, r14d
    js      .g_done
    mov     r10d, 1
    lea     r15d, [r14 + 1]
.g_inner:
    cmp     r15d, dword [rel lp_n]
    jge     .g_store
    movsxd  rax, r15d
    movsxd  rcx, r14d
    mov     edx, dword [rbx + rax*4]
    cmp     edx, dword [rbx + rcx*4]
    jle     .g_next
    mov     edx, dword [rbp + rax*4]
    cmp     edx, dword [rbp + rcx*4]
    jle     .g_next
    mov     edx, dword [r13 + rax*4]
    inc     edx
    cmp     edx, r10d
    jle     .g_next
    mov     r10d, edx
.g_next:
    inc     r15d
    jmp     .g_inner
.g_store:
    movsxd  rax, r14d
    mov     dword [r13 + rax*4], r10d
    dec     r14d
    jmp     .g_outer
.g_done:

    lea     rdi, [rel lp_id]
    movsxd  rcx, dword [rel lp_k]
    xor     r14d, r14d
.find:
    cmp     dword [rdi + r14*4], ecx
    je      .found
    inc     r14d
    jmp     .find
.found:
    movsxd  rax, r14d
    mov     edx, dword [r12 + rax*4]
    add     edx, dword [r13 + rax*4]
    dec     edx
    mov     eax, edx
    jmp     .out
.one:
    mov     eax, 1
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
