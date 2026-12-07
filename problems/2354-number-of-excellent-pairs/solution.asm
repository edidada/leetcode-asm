; LeetCode 2354. Number of Excellent Pairs
; long long countExcellentPairs(int *nums, int numsSize, int k)
; 关键恒等式：popcount(a & b) + popcount(a | b) = popcount(a) + popcount(b)。
; 数对只取决于取值集合与顺序，先排序去重，再按 popcount 统计频次。
; 最后枚举两个 popcount 值 i、j，若 i + j >= k 则累加 freq[i] * freq[j]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 rax

default rel

section .bss
align 4
cep_buf:
    resd 100000                     ; 去重前的副本
cep_freq:
    resd 32

section .text
global countExcellentPairs
countExcellentPairs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edx               ; k
    lea     r15, [rel cep_buf]
    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .copy_done
    mov     eax, [rdi + rcx*4]
    mov     [r15 + rcx*4], eax
    inc     ecx
    jmp     .copy
.copy_done:
    mov     r13d, esi               ; n
    mov     rdi, r15
    xor     esi, esi
    lea     edx, [r13 - 1]
    call    sort_int

    lea     r14, [rel cep_freq]
    xor     ecx, ecx
.zero:
    cmp     ecx, 32
    jge     .zero_done
    mov     dword [r14 + rcx*4], 0
    inc     ecx
    jmp     .zero
.zero_done:
    xor     ecx, ecx
    mov     ebx, -1                 ; previous unique value
.uniq:
    cmp     ecx, r13d
    jge     .count
    mov     eax, [r15 + rcx*4]
    cmp     eax, ebx
    je      .unext
    mov     ebx, eax
    xor     edx, edx                ; popcount
.pc:
    test    eax, eax
    jz      .pcd
    mov     r8d, eax
    dec     eax
    and     eax, r8d
    inc     edx
    jmp     .pc
.pcd:
    inc     dword [r14 + rdx*4]
.unext:
    inc     ecx
    jmp     .uniq
.count:
    xor     ebx, ebx                ; 64-bit answer
    xor     r8d, r8d                ; i
.outer:
    cmp     r8d, 32
    jge     .done
    mov     r9d, [r14 + r8*4]
    test    r9d, r9d
    jz      .onext
    mov     r10d, r12d
    sub     r10d, r8d               ; j must be >= k - i
    jns     .jok
    xor     r10d, r10d
.jok:
    mov     r11d, r10d
.inner:
    cmp     r11d, 32
    jge     .onext
    mov     edx, [r14 + r11*4]
    mov     eax, r9d
    imul    rax, rdx
    add     rbx, rax
    inc     r11d
    jmp     .inner
.onext:
    inc     r8d
    jmp     .outer
.done:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void sort_int(int *arr, int lo, int hi)
; 原地快速排序（Hoare 划分，取中间元素作为枢轴）。
sort_int:
    cmp     esi, edx
    jge     .ret
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, esi
    mov     r13d, edx
    mov     eax, esi
    add     eax, edx
    sar     eax, 1
    mov     r14d, [rdi + rax*4]
    mov     ebx, esi
    mov     r8d, edx
.part:
    cmp     ebx, r8d
    jg      .split
.l1:
    cmp     dword [rdi + rbx*4], r14d
    jge     .l2
    inc     ebx
    jmp     .l1
.l2:
    cmp     dword [rdi + r8*4], r14d
    jle     .l3
    dec     r8d
    jmp     .l2
.l3:
    cmp     ebx, r8d
    jg      .split
    mov     eax, [rdi + rbx*4]
    mov     ecx, [rdi + r8*4]
    mov     [rdi + rbx*4], ecx
    mov     [rdi + r8*4], eax
    inc     ebx
    dec     r8d
    jmp     .part
.split:
    mov     r15d, r8d
    cmp     r12d, r15d
    jge     .no_left
    mov     esi, r12d
    mov     edx, r15d
    call    sort_int
.no_left:
    cmp     ebx, r13d
    jge     .fin
    mov     esi, ebx
    mov     edx, r13d
    call    sort_int
.fin:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
