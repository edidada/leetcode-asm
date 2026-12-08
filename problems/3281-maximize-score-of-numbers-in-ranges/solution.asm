; LeetCode 3281. Maximize Score of Numbers in Ranges
; int maxPossibleScore(int *start, int startSize, int d)
; 排序后二分最小间距 g：贪心取 x0 = start[0]，之后 x_i = max(x_{i-1}+g, start[i])，
; 并检查 x_i <= start[i] + d。
;
; System V AMD64 ABI: rdi = start, esi = startSize, edx = d, 返回值 eax

default rel

section .bss
align 16
mx_st: resd 100000
mx_n:  resd 1
mx_d:  resd 1

section .text

; 整数升序大顶堆下滤：edi = root, esi = end
sift_int:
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
    lea     r8, [rel mx_st]
    movsxd  r9, ebx
    movsxd  r10, eax
    mov     ecx, dword [r8 + r9*4]
    mov     edx, dword [r8 + r10*4]
    cmp     edx, ecx
    jle     .have
    inc     ebx
.have:
    lea     r8, [rel mx_st]
    movsxd  r9, ebx
    movsxd  r10, r12d
    mov     ecx, dword [r8 + r9*4]
    mov     edx, dword [r8 + r10*4]
    cmp     ecx, edx
    jle     .done
    mov     dword [r8 + r9*4], edx
    mov     dword [r8 + r10*4], ecx
    mov     r12d, ebx
    jmp     .loop
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

; 检查间距 gap（edi）是否可行
check_gap:
    lea     r8, [rel mx_st]
    movsxd  r9, dword [rel mx_n]
    movsxd  r10, edi
    movsxd  rax, dword [r8]         ; cur
    mov     ecx, 1
.loop:
    cmp     ecx, r9d
    jge     .true
    add     rax, r10
    movsxd  rdx, dword [r8 + rcx*4]
    cmp     rax, rdx
    jge     .nolow
    mov     rax, rdx
.nolow:
    movsxd  r11, dword [rel mx_d]
    add     rdx, r11
    cmp     rax, rdx
    jg      .false
    inc     ecx
    jmp     .loop
.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

global maxPossibleScore
maxPossibleScore:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; start
    mov     r13d, esi               ; n
    mov     dword [rel mx_n], esi
    mov     dword [rel mx_d], edx
    cmp     r13d, 1
    jle     .zero

    lea     rdi, [rel mx_st]
    xor     r8d, r8d
.copy:
    cmp     r8d, r13d
    jge     .copied
    mov     eax, dword [r12 + r8*4]
    mov     dword [rdi + r8*4], eax
    inc     r8d
    jmp     .copy
.copied:

    ; heapsort
    mov     r14d, r13d
    sub     r14d, 2
    sar     r14d, 1
.build:
    test    r14d, r14d
    js      .bd
    mov     edi, r14d
    lea     esi, [r13 - 1]
    call    sift_int
    dec     r14d
    jmp     .build
.bd:
    mov     r14d, r13d
    dec     r14d
.ext:
    test    r14d, r14d
    jle     .sorted
    lea     rdi, [rel mx_st]
    movsxd  rax, r14d
    mov     ecx, dword [rdi]
    mov     edx, dword [rdi + rax*4]
    mov     dword [rdi], edx
    mov     dword [rdi + rax*4], ecx
    dec     r14d
    xor     edi, edi
    mov     esi, r14d
    call    sift_int
    jmp     .ext
.sorted:

    ; hi = st[n-1] + d - st[0]
    lea     rdi, [rel mx_st]
    movsxd  rax, dword [rdi + r13*4 - 4]
    movsxd  rcx, dword [rel mx_d]
    add     rax, rcx
    movsxd  rcx, dword [rdi]
    sub     rax, rcx
    mov     r14, rax                ; hi
    xor     r12d, r12d              ; lo
.bs:
    cmp     r12, r14
    jge     .ans
    lea     r15, [r12 + r14]
    inc     r15
    shr     r15, 1                  ; mid = (lo+hi+1)/2
    mov     edi, r15d
    call    check_gap
    test    eax, eax
    jz      .lower
    mov     r12, r15
    jmp     .bs
.lower:
    lea     r14, [r15 - 1]
    jmp     .bs
.ans:
    mov     eax, r12d
    jmp     .out
.zero:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
