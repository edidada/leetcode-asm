; LeetCode 3649. Number of Perfect Pairs
; long long perfectPairs(int **points, int pointsSize, int *pointsColSize)
; 将每个点 (x, y) 变换为 v = max(|x|, |y|)（沿用 perfect pair 的等价形式），
; 之后一对 (a <= b) 是 perfect pair 当且仅当 b <= 2a。
; 排序后用双指针统计满足条件的下标对数量。
;
; System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize

default rel

section .bss
align 8
vals:   resd 100005

section .text
; 升序排序：rdi = a, esi = n
sift_int:
    lea     eax, [r9 + r9 + 1]
    cmp     eax, r10d
    jge     .done
    lea     edx, [rax + 1]
    cmp     edx, r10d
    jge     .cmp
    mov     ecx, [rdi + rax*4]
    mov     r11d, [rdi + rdx*4]
    cmp     ecx, r11d
    jge     .cmp
    mov     eax, edx
.cmp:
    mov     ecx, [rdi + rax*4]
    mov     edx, [rdi + r9*4]
    cmp     edx, ecx
    jge     .done
    mov     [rdi + r9*4], ecx
    mov     [rdi + rax*4], edx
    mov     r9d, eax
    jmp     sift_int
.done:
    ret

sort_ints:
    push    rbx
    mov     r8d, esi
    shr     r8d, 1
    dec     r8d
.build:
    test    r8d, r8d
    js      .prep
    mov     r9d, r8d
    mov     r10d, esi
    call    sift_int
    dec     r8d
    jmp     .build
.prep:
    mov     r8d, esi
    dec     r8d
.extract:
    test    r8d, r8d
    jle     .done
    mov     eax, [rdi]
    mov     ecx, [rdi + r8*4]
    mov     [rdi], ecx
    mov     [rdi + r8*4], eax
    xor     r9d, r9d
    mov     r10d, r8d
    call    sift_int
    dec     r8d
    jmp     .extract
.done:
    pop     rbx
    ret

global perfectPairs
perfectPairs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12d, esi               ; n
    mov     r13, rdi                ; points
    lea     r14, [rel vals]

    ; v = max(|x|, |y|)
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .copied
    mov     r8, [r13 + rcx*8]

    mov     eax, [r8]
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx

    mov     edx, [r8 + 4]
    mov     r9d, edx
    sar     r9d, 31
    xor     edx, r9d
    sub     edx, r9d

    cmp     eax, edx
    jge     .keep
    mov     eax, edx
.keep:
    mov     [r14 + rcx*4], eax
    inc     ecx
    jmp     .copy
.copied:
    mov     rdi, r14
    mov     esi, r12d
    call    sort_ints

    xor     r8d, r8d                ; i
    xor     r9d, r9d                ; j
    xor     r10, r10                ; 答案

.loop:
    cmp     r8d, r12d
    jge     .done
    lea     eax, [r8 + 1]
    cmp     r9d, eax
    jge     .j_ok
    mov     r9d, eax
.j_ok:
    movsxd  rax, dword [r14 + r8*4]
    add     rax, rax                ; 2 * vals[i]
.advance:
    cmp     r9d, r12d
    jge     .adv_done
    movsxd  rdx, dword [r14 + r9*4]
    cmp     rdx, rax
    jg      .adv_done
    inc     r9d
    jmp     .advance
.adv_done:
    mov     eax, r9d
    sub     eax, r8d
    dec     eax
    movsxd  rax, eax
    add     r10, rax
    inc     r8d
    jmp     .loop

.done:
    mov     rax, r10
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
