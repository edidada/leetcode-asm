; LeetCode 2167. Minimum Time to Remove All Cars Containing Illegal Goods
; int minimumTime(char *s)
; 最优策略是：前缀中的 1 从左侧清除，后缀中的 1 从右侧清除。
; 枚举相邻两个 1 之间的分割点，代价 = (前一个 1 的位置 + 1) + (n - 当前 1 的位置)。

default rel

section .text
global minimumTime
minimumTime:
    xor     ecx, ecx                ; n
.len:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len
.len_done:
    mov     esi, ecx                ; n

    mov     r8d, -1                 ; 第一个 1
    mov     r9d, -1                 ; 最后一个 1
    xor     ecx, ecx
.scan:
    cmp     ecx, esi
    jge     .bounds
    cmp     byte [rdi + rcx], '1'
    jne     .scan_next
    cmp     r8d, -1
    jne     .not_first
    mov     r8d, ecx
.not_first:
    mov     r9d, ecx
.scan_next:
    inc     ecx
    jmp     .scan

.bounds:
    cmp     r8d, -1
    je      .zero
    ; 全部从左侧或全部从右侧
    lea     eax, [r9 + 1]
    mov     r11d, eax
    mov     eax, esi
    sub     eax, r8d
    cmp     eax, r11d
    cmovl   r11d, eax

    ; 枚举相邻 1 之间的分割点
    mov     r10d, r8d               ; prev
    lea     ecx, [r8 + 1]
.split_loop:
    cmp     ecx, esi
    jge     .done
    cmp     byte [rdi + rcx], '1'
    jne     .split_next
    lea     eax, [r10 + 1]
    mov     edx, esi
    sub     edx, ecx
    add     eax, edx
    cmp     eax, r11d
    cmovl   r11d, eax
    mov     r10d, ecx
.split_next:
    inc     ecx
    jmp     .split_loop

.done:
    mov     eax, r11d
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
