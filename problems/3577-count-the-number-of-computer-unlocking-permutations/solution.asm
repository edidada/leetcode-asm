; LeetCode 3577. Count the Number of Computer Unlocking Permutations
; int countPermutations(int *complexity, int complexitySize)
; 电脑 0 的密码已经解密。其余每台电脑 i 都必须满足
; complexity[i] > complexity[0]，否则无法解锁，答案为 0。
; 满足条件时，除 0 以外的 n-1 台电脑任意排列都合法，答案是 (n-1)!。
;
; System V AMD64 ABI: rdi = complexity, esi = complexitySize

default rel

section .text
global countPermutations
countPermutations:
    mov     r8d, dword [rdi]        ; complexity[0]
    mov     eax, 1
    mov     ecx, 1
    mov     r9d, 1000000007
.loop:
    cmp     ecx, esi
    jge     .done
    cmp     dword [rdi + rcx*4], r8d
    jle     .zero
    imul    rax, rcx
    xor     edx, edx
    div     r9
    mov     rax, rdx
    inc     ecx
    jmp     .loop
.done:
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
