; LeetCode 3759. Count Elements With at Least K Greater Values
; int countElements(int *nums, int numsSize, int k)
; 升序排序后按「相同值块」处理：块 [i, j) 的元素严格大于它的个数是 n - j，
; 若 n - j >= k 则整块计入答案。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .bss
align 8
vals:   resd 100005

section .text
; 堆下沉：rdi = 数组, r9d = 起点, r10d = 堆大小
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

; 升序堆排序：rdi = 数组, esi = 元素个数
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

global countElements
countElements:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, esi               ; n
    mov     r13d, edx               ; k
    lea     r14, [rel vals]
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

    xor     r8d, r8d                ; 答案
    xor     ecx, ecx                ; 块起点
.block:
    cmp     ecx, r12d
    jge     .fin
    mov     edx, ecx                ; 块内游标
.scan:
    cmp     edx, r12d
    jge     .block_end
    mov     eax, [r14 + rdx*4]
    cmp     eax, [r14 + rcx*4]
    jne     .block_end
    inc     edx
    jmp     .scan
.block_end:
    mov     eax, r12d
    sub     eax, edx
    cmp     eax, r13d
    jl      .next_block
    mov     eax, edx
    sub     eax, ecx
    add     r8d, eax
.next_block:
    mov     ecx, edx
    jmp     .block
.fin:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits