; LeetCode 1781. Sum of Beauty of All Substrings
; int beautySum(char *s)
; 枚举所有子串，维护 26 个字母的出现次数，子串美丽度为出现次数的最大值减最小值
; （最小值只统计出现过的字母）。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
align 4
beauty_cnt:
    resd 26

section .text
global beautySum
beautySum:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    xor     r12d, r12d              ; 字符串长度
.len:
    cmp     byte [rbx + r12], 0
    je      .len_done
    inc     r12d
    jmp     .len
.len_done:
    xor     r15d, r15d              ; 答案
    lea     r9, [rel beauty_cnt]
    xor     r13d, r13d              ; 子串起点

.outer:
    cmp     r13d, r12d
    jge     .done
    xor     ecx, ecx
.zero:
    cmp     ecx, 26
    jge     .inner_init
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    jmp     .zero

.inner_init:
    mov     r14d, r13d              ; 子串终点
.inner:
    cmp     r14d, r12d
    jge     .next_outer
    movzx   eax, byte [rbx + r14]
    sub     eax, 'a'
    inc     dword [r9 + rax*4]

    xor     r10d, r10d              ; max count
    mov     r11d, 0x7fffffff        ; min count
    xor     ecx, ecx
.scan:
    cmp     ecx, 26
    jge     .add
    mov     eax, dword [r9 + rcx*4]
    test    eax, eax
    jz      .scan_next
    cmp     eax, r10d
    jle     .chk_min
    mov     r10d, eax
.chk_min:
    cmp     eax, r11d
    jge     .scan_next
    mov     r11d, eax
.scan_next:
    inc     ecx
    jmp     .scan

.add:
    mov     eax, r10d
    sub     eax, r11d
    add     r15d, eax
    inc     r14d
    jmp     .inner

.next_outer:
    inc     r13d
    jmp     .outer

.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
