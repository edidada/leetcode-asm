; LeetCode 2287. Rearrange Characters to Make Target String
; int rearrangeCharacters(char *s, char *target)
; 统计 s 和 target 中各字母的次数，答案为 target 每个字母所需次数的商的最小值。
;
; System V AMD64 ABI: rdi = s, rsi = target, 返回值 eax

default rel

section .bss
align 4
source_counts:
    resd 26
target_counts:
    resd 26

section .text
global rearrangeCharacters
rearrangeCharacters:
    lea     r8, [rel source_counts]
    lea     r9, [rel target_counts]
    xor     ecx, ecx

.zero:
    cmp     ecx, 26
    jge     .count_s
    mov     dword [r8 + rcx*4], 0
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    jmp     .zero

.count_s:
    xor     ecx, ecx
.cs_loop:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .count_t
    movzx   edx, al
    sub     edx, 'a'
    inc     dword [r8 + rdx*4]
    inc     ecx
    jmp     .cs_loop

.count_t:
    xor     ecx, ecx
.ct_loop:
    mov     al, byte [rsi + rcx]
    test    al, al
    jz      .compute
    movzx   edx, al
    sub     edx, 'a'
    inc     dword [r9 + rdx*4]
    inc     ecx
    jmp     .ct_loop

.compute:
    mov     r11d, 0x7fffffff        ; 最小商
    xor     ecx, ecx
.cloop:
    cmp     ecx, 26
    jge     .done
    mov     r10d, dword [r9 + rcx*4] ; target 中该字母的次数
    test    r10d, r10d
    jz      .next
    mov     eax, dword [r8 + rcx*4]
    xor     edx, edx
    div     r10d                    ; eax = s_count / target_count
    cmp     eax, r11d
    jge     .next
    mov     r11d, eax
.next:
    inc     ecx
    jmp     .cloop

.done:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
