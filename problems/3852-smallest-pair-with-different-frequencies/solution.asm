; LeetCode 3852. Smallest Pair With Different Frequencies
; int *minDistinctFreqPair(int *nums, int numsSize, int *returnSize)
; x 越小越好，所以 x 取最小值那一块；再按值升序找第一个频次不同的块作为 y。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 8
mp_buf:     resd 100005
mp_res:     resd 2

section .text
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
    jle     .fin
    mov     eax, [rdi]
    mov     ecx, [rdi + r8*4]
    mov     [rdi], ecx
    mov     [rdi + r8*4], eax
    xor     r9d, r9d
    mov     r10d, r8d
    call    sift_int
    dec     r8d
    jmp     .extract
.fin:
    pop     rbx
    ret

global minDistinctFreqPair
minDistinctFreqPair:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, esi               ; n
    mov     r15, rdx                ; returnSize
    lea     r14, [rel mp_buf]
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .sort
    mov     eax, [rdi + rcx*4]
    mov     [r14 + rcx*4], eax
    inc     ecx
    jmp     .copy
.sort:
    mov     rdi, r14
    mov     esi, r12d
    call    sort_ints

    mov     r8d, [r14]              ; x0 = 最小值
    xor     r9d, r9d                ; 游标
    xor     r11d, r11d              ; f0
.first:
    cmp     r9d, r12d
    jge     .none
    movsxd  rax, r9d
    cmp     r8d, [r14 + rax*4]
    jne     .find
    inc     r11d
    inc     r9d
    jmp     .first
.find:
    cmp     r9d, r12d
    jge     .none
    mov     r10d, [r14 + r9*4]      ; 候选值 y
    xor     r13d, r13d              ; 该块频次
.blk:
    cmp     r9d, r12d
    jge     .cmpfreq
    movsxd  rax, r9d
    cmp     r10d, [r14 + rax*4]
    jne     .cmpfreq
    inc     r13d
    inc     r9d
    jmp     .blk
.cmpfreq:
    cmp     r13d, r11d
    jne     .found
    jmp     .find
.none:
    mov     dword [rel mp_res], -1
    mov     dword [rel mp_res + 4], -1
    jmp     .out
.found:
    mov     dword [rel mp_res], r8d
    mov     dword [rel mp_res + 4], r10d
.out:
    mov     dword [r15], 2
    lea     rax, [rel mp_res]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits