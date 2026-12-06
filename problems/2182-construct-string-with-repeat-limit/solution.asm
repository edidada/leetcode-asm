; LeetCode 2182. Construct String With Repeat Limit
; char *repeatLimitedString(char *s, int repeatLimit)
; 统计 26 个字母的出现次数，每次尽量取当前能取的最大字母；
; 若该字母已经连续使用了 repeatLimit 次，则退而取次大的字母。

default rel

%define ALPHA 26

section .bss
align 4
letter_count:
    resd ALPHA
repeat_result:
    resb 100002

section .text
global repeatLimitedString
repeatLimitedString:
    lea     r8, [rel letter_count]
    xor     ecx, ecx
.clear:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, ALPHA
    jl      .clear

    mov     edx, esi                ; repeatLimit（edx 保持不变）
    xor     ecx, ecx
.count:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .build_init
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.build_init:
    lea     r9, [rel repeat_result]
    xor     r10d, r10d              ; 输出长度
    mov     r11d, -1                ; 上一个字符
    xor     esi, esi                ; 当前连续长度

.build:
    mov     ecx, 25                 ; 从 'z' 开始找
.find:
    test    ecx, ecx
    js      .done
    cmp     dword [r8 + rcx*4], 0
    jle     .find_next
    cmp     ecx, r11d
    jne     .take
    cmp     esi, edx
    jl      .take
.find_next:
    dec     ecx
    jmp     .find

.take:
    lea     eax, [rcx + 'a']
    mov     byte [r9 + r10], al
    inc     r10d
    dec     dword [r8 + rcx*4]
    cmp     ecx, r11d
    jne     .new_run
    inc     esi
    jmp     .build
.new_run:
    mov     r11d, ecx
    mov     esi, 1
    jmp     .build

.done:
    mov     byte [r9 + r10], 0
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
