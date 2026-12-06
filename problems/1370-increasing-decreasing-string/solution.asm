; LeetCode 1370. Increasing Decreasing String
; char *sortString(char *s)
; 统计 26 个字母的出现次数，然后反复：
;   从小到大取一遍非零字母，再从大到小取一遍，直到所有字符用完。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = 结果字符串

default rel

section .bss
align 4
incdec_counts:
    resd 26
align 1
incdec_buffer:
    resb 512

section .text
global sortString
sortString:
    lea     r8, [rel incdec_counts]

    xor     ecx, ecx
    xor     eax, eax
.clear:
    cmp     ecx, 26
    jge     .scan_start
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .clear

.scan_start:
    xor     ecx, ecx
.scan:
    movzx   edx, byte [rdi + rcx]
    test    dl, dl
    jz      .scan_done
    sub     edx, 'a'
    inc     dword [r8 + rdx*4]
    inc     ecx
    jmp     .scan

.scan_done:
    mov     r10d, ecx               ; 剩余字符数
    lea     r9, [rel incdec_buffer]
    xor     r11d, r11d              ; 输出下标

.outer:
    test    r10d, r10d
    jz      .term

    xor     ecx, ecx                ; 升序
.asc:
    cmp     ecx, 26
    jge     .desc_start
    cmp     dword [r8 + rcx*4], 0
    jle     .asc_next
    mov     edx, dword [r8 + rcx*4]
    dec     edx
    mov     dword [r8 + rcx*4], edx
    mov     eax, ecx
    add     eax, 'a'
    mov     byte [r9 + r11], al
    inc     r11d
    dec     r10d
.asc_next:
    inc     ecx
    jmp     .asc

.desc_start:
    mov     ecx, 25                 ; 降序
.desc:
    test    ecx, ecx
    jl      .outer
    cmp     dword [r8 + rcx*4], 0
    jle     .desc_next
    mov     edx, dword [r8 + rcx*4]
    dec     edx
    mov     dword [r8 + rcx*4], edx
    mov     eax, ecx
    add     eax, 'a'
    mov     byte [r9 + r11], al
    inc     r11d
    dec     r10d
.desc_next:
    dec     ecx
    jmp     .desc

.term:
    mov     byte [r9 + r11], 0
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
