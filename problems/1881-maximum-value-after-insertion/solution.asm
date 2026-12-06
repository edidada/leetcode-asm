; LeetCode 1881. Maximum Value after Insertion
; char *maxValue(char *n, int x)
; 正数：插入到第一个比 x 小的数字之前，使高位尽量大。
; 负数：插入到第一个比 x 大的数字之前，使绝对值尽量小。
; 结果写入静态缓冲区。
;
; System V AMD64 ABI: rdi = n, esi = x, 返回值 rax

default rel

section .bss
mv_buffer:
    resb 100005

section .text
global maxValue
maxValue:
    lea     r8, [rel mv_buffer]

    xor     ecx, ecx                ; 原字符串长度
.len:
    cmp     byte [rdi + rcx], 0
    je      .have_len
    inc     ecx
    jmp     .len
.have_len:
    xor     edx, edx                ; 插入位置
    cmp     byte [rdi], '-'
    jne     .positive
    mov     edx, 1
.neg_scan:
    cmp     edx, ecx
    jge     .copy
    mov     al, byte [rdi + rdx]
    sub     al, '0'
    cmp     al, sil
    jg      .copy                   ; 第一个大于 x 的数字，插在它前面
    inc     edx
    jmp     .neg_scan

.positive:
    cmp     edx, ecx
    jge     .copy
    mov     al, byte [rdi + rdx]
    sub     al, '0'
    cmp     al, sil
    jl      .copy                   ; 第一个小于 x 的数字，插在它前面
    inc     edx
    jmp     .positive

.copy:
    mov     r9, r8                  ; 输出指针
    xor     r10d, r10d              ; 输出下标
    xor     r11d, r11d              ; 输入下标
.copy_loop:
    cmp     r11d, ecx
    jge     .after
    cmp     r11d, edx
    jne     .copy_one
    mov     al, sil
    add     al, '0'
    mov     byte [r9 + r10], al
    inc     r10d
.copy_one:
    mov     al, byte [rdi + r11]
    mov     byte [r9 + r10], al
    inc     r10d
    inc     r11d
    jmp     .copy_loop
.after:
    cmp     r11d, edx
    jne     .terminate
    mov     al, sil
    add     al, '0'
    mov     byte [r9 + r10], al
    inc     r10d
.terminate:
    mov     byte [r9 + r10], 0
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
