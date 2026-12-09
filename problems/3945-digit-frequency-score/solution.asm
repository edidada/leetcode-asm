; LeetCode 3945. Digit Frequency Score
; int digitFrequencyScore(int n)
; 统计每个数字出现次数，再把 d * freq(d) 累加。
;
; System V AMD64 ABI: edi = n

default rel

section .bss
align 8
df_cnt:     resd 10

section .text
global digitFrequencyScore
digitFrequencyScore:
    lea     r8, [rel df_cnt]
    xor     ecx, ecx
.clear:
    cmp     ecx, 10
    jge     .split
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .clear
.split:
    mov     eax, edi
    mov     r9d, 10
.loop:
    xor     edx, edx
    div     r9d
    movsxd  rcx, edx
    inc     dword [r8 + rcx*4]
    test    eax, eax
    jnz     .loop
.sum:
    xor     eax, eax
    xor     ecx, ecx
.each:
    cmp     ecx, 10
    jge     .done
    movsxd  rdx, ecx
    mov     r9d, [r8 + rdx*4]
    imul    r9d, ecx
    add     eax, r9d
    inc     ecx
    jmp     .each
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits