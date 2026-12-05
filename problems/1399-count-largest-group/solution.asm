; LeetCode 1399. Count Largest Group
; int countLargestGroup(int n)
; 统计 1..n 每个数的数位和，按数位和分组，求元素最多的组有多少个。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .bss
align 4
group_counts:
    resd 40

section .text
global countLargestGroup
countLargestGroup:
    lea     r8, [rel group_counts]

    xor     eax, eax                ; 清零计数（数位和最大 36）
.zero:
    cmp     eax, 37
    jge     .fill_init
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zero

.fill_init:
    mov     ecx, 1                  ; i = 1
.fill:
    cmp     ecx, edi
    jg      .find_max_init
    mov     eax, ecx
    xor     r11d, r11d              ; digit sum
.digit:
    test    eax, eax
    jz      .digit_done
    xor     edx, edx
    mov     r9d, 10
    div     r9d                     ; eax = quotient, edx = remainder
    add     r11d, edx
    jmp     .digit
.digit_done:
    inc     dword [r8 + r11*4]
    inc     ecx
    jmp     .fill

.find_max_init:
    xor     eax, eax                ; best size
    mov     ecx, 1
.find_max:
    cmp     ecx, 37
    jge     .count_init
    mov     edx, dword [r8 + rcx*4]
    cmp     edx, eax
    jle     .fm_next
    mov     eax, edx
.fm_next:
    inc     ecx
    jmp     .find_max

.count_init:
    xor     r11d, r11d              ; number of groups with best size
    mov     ecx, 1
.count:
    cmp     ecx, 37
    jge     .done
    mov     edx, dword [r8 + rcx*4]
    cmp     edx, eax
    jne     .c_next
    inc     r11d
.c_next:
    inc     ecx
    jmp     .count

.done:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
