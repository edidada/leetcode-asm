; LeetCode 3438. Find Valid Pair of Adjacent Digits in String
; char *findValidPair(char *s)
; 先统计每个数字出现次数，再扫描相邻字符：两者不同，且各自出现次数
; 恰好等于该数字本身时即为答案。结果写入静态缓冲区。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .bss
align 4
digit_counts:
    resd 10
pair_buffer:
    resb 3

section .text
global findValidPair
findValidPair:
    lea     r8, [rel digit_counts]
    xor     ecx, ecx
.zero:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, 10
    jl      .zero

    xor     ecx, ecx
.count:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    je      .scan
    sub     eax, '0'
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.scan:
    xor     ecx, ecx
.pair:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    je      .none
    movzx   edx, byte [rdi + rcx + 1]
    test    edx, edx
    je      .none
    cmp     eax, edx
    je      .next                   ; 两个数字必须不同
    sub     eax, '0'
    sub     edx, '0'
    cmp     dword [r8 + rax*4], eax
    jne     .next
    cmp     dword [r8 + rdx*4], edx
    jne     .next

    lea     r9, [rel pair_buffer]   ; 构造结果
    add     eax, '0'
    add     edx, '0'
    mov     byte [r9], al
    mov     byte [r9 + 1], dl
    mov     byte [r9 + 2], 0
    mov     rax, r9
    ret

.next:
    inc     ecx
    jmp     .pair

.none:
    lea     rax, [rel pair_buffer]
    mov     byte [rax], 0
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
