; LeetCode 2799. Count Complete Subarrays in an Array
; int countCompleteSubarrays(int *nums, int numsSize)
; 先统计整个数组的不同元素个数 D，然后滑动窗口统计包含全部 D 种元素的子数组数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 4
complete_seen:  resd 2001
complete_count: resd 2001

section .text
global countCompleteSubarrays
countCompleteSubarrays:
    push    r12
    push    r13
    mov     r12d, esi               ; n
    mov     r13, rdi                ; nums

    lea     r8, [rel complete_seen]
    xor     ecx, ecx
.zero_seen:
    cmp     ecx, 2001
    jge     .collect
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero_seen

.collect:
    xor     r9d, r9d                ; 不同元素总数
    xor     ecx, ecx
.collect_loop:
    cmp     ecx, r12d
    jge     .zero_count
    mov     eax, dword [r13 + rcx*4]
    cmp     dword [r8 + rax*4], 0
    jne     .collect_next
    mov     dword [r8 + rax*4], 1
    inc     r9d
.collect_next:
    inc     ecx
    jmp     .collect_loop

.zero_count:
    lea     r8, [rel complete_count]
    xor     ecx, ecx
.zero_loop:
    cmp     ecx, 2001
    jge     .slide
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero_loop

.slide:
    xor     eax, eax                ; 答案
    xor     ecx, ecx                ; left
    xor     edx, edx                ; right
    xor     r10d, r10d              ; 窗口内不同元素数

.loop:
    cmp     edx, r12d
    jge     .done
    mov     r11d, dword [r13 + rdx*4]
    mov     esi, dword [r8 + r11*4]
    test    esi, esi
    jnz     .inc
    inc     r10d
.inc:
    inc     esi
    mov     dword [r8 + r11*4], esi

.shrink:
    cmp     r10d, r9d
    jne     .next
    mov     esi, r12d
    sub     esi, edx
    add     eax, esi                ; 以当前 left 开头的合法子数组数
    mov     r11d, dword [r13 + rcx*4]
    mov     esi, dword [r8 + r11*4]
    dec     esi
    mov     dword [r8 + r11*4], esi
    test    esi, esi
    jnz     .shrink_next
    dec     r10d
.shrink_next:
    inc     ecx
    jmp     .shrink

.next:
    inc     edx
    jmp     .loop

.done:
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
