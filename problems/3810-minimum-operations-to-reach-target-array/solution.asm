; LeetCode 3810. Minimum Operations to Reach Target Array
; int minOperations(int *nums, int numsSize, int *target, int targetSize)
; 每次操作可以选定一个值 x，把所有 x 段同时改成 target；
; 因此答案就是「nums[i] != target[i] 的位置上 nums[i] 的不同取值个数」。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = target, ecx = targetSize

default rel

section .bss
align 8
mo_buf:     resd 100005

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

global minOperations
minOperations:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, esi               ; n
    lea     r13, [rel mo_buf]
    xor     r14d, r14d              ; 不匹配个数
    xor     ecx, ecx
.collect:
    cmp     ecx, r12d
    jge     .sort
    mov     eax, [rdi + rcx*4]
    cmp     eax, [rdx + rcx*4]
    je      .cnext
    mov     [r13 + r14*4], eax
    inc     r14d
.cnext:
    inc     ecx
    jmp     .collect
.sort:
    mov     rdi, r13
    mov     esi, r14d
    call    sort_ints

    xor     r8d, r8d                ; 不同值计数
    xor     ecx, ecx
.block:
    cmp     ecx, r14d
    jge     .done
    inc     r8d
    mov     eax, [r13 + rcx*4]
.skip:
    inc     ecx
    cmp     ecx, r14d
    jge     .block
    cmp     eax, [r13 + rcx*4]
    je      .skip
    jmp     .block
.done:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits