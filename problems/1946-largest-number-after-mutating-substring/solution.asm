; LeetCode 1946. Largest Number After Mutating Substring
; char *maximumNumber(char *num, int changeSize, int *change)
; 从左到右找到第一个 change[d] > d 的位置作为替换区间起点，随后只要
; change[d] >= d 就继续替换；一旦 change[d] < d 立即停止。
; 直接原地修改 num 并返回。
;
; System V AMD64 ABI: rdi = num, esi = changeSize, rdx = change, 返回值 rax

default rel

section .text
global maximumNumber
maximumNumber:
    mov     rax, rdi                ; 返回值
    mov     r9, rdx                 ; change 数组

    ; 求字符串长度
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len
.len_done:
    xor     esi, esi                ; i = 0
.find:
    cmp     esi, ecx
    jge     .done
    movzx   edx, byte [rdi + rsi]
    sub     edx, '0'
    mov     r8d, dword [r9 + rdx*4]
    cmp     r8d, edx
    jg      .apply
    inc     esi
    jmp     .find

.apply:
    cmp     esi, ecx
    jge     .done
    movzx   edx, byte [rdi + rsi]
    sub     edx, '0'
    mov     r8d, dword [r9 + rdx*4]
    cmp     r8d, edx
    jl      .done                   ; 再替换会变小，停止
    add     r8d, '0'
    mov     byte [rdi + rsi], r8b
    inc     esi
    jmp     .apply

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
