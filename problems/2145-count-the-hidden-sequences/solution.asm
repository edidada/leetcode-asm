; LeetCode 2145. Count the Hidden Sequences
; int numberOfArrays(int *differences, int differencesSize, int lower, int upper)
; 设隐藏数组首项为 x。前缀和的范围是 [minP, maxP]，
; 则 x + minP >= lower 且 x + maxP <= upper，可选的 x 个数即为答案。

default rel

section .text
global numberOfArrays
numberOfArrays:
    xor     r8, r8                  ; 当前前缀和
    xor     r9, r9                  ; 最小前缀和
    xor     r10, r10                ; 最大前缀和
    xor     eax, eax                ; i

.loop:
    cmp     eax, esi
    jge     .done
    movsxd  r11, dword [rdi + rax*4]
    add     r8, r11
    cmp     r8, r9
    cmovl   r9, r8
    cmp     r8, r10
    cmovg   r10, r8
    inc     eax
    jmp     .loop

.done:
    mov     rax, r10
    sub     rax, r9                 ; span = maxP - minP
    movsxd  rdx, edx                ; lower
    movsxd  rcx, ecx                ; upper
    sub     rcx, rdx                ; upper - lower
    sub     rcx, rax
    inc     rcx                     ; 可选的 x 个数
    xor     eax, eax
    test    rcx, rcx
    jle     .ret
    mov     eax, ecx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
