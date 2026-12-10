; LeetCode 781. Rabbits in Forest
; int numRabbits(int* answers, int answersSize)
;
; 同一个答案 r 的兔子至少 r+1 只一组；计数 c 需要 ceil(c/(r+1)) 组。

%define MAXK 1001

section .bss
align 4
cnt: resd MAXK

section .text
global numRabbits
numRabbits:
    push    rbx
    lea     rbx, [rel cnt]
    xor     eax, eax
    mov     ecx, MAXK
.clr:
    mov     dword [rbx + rax*4], 0
    inc     eax
    cmp     eax, ecx
    jb      .clr

    xor     ecx, ecx
.cnt:
    cmp     ecx, esi
    jge     .sum
    movsxd  rax, ecx
    mov     eax, [rdi + rax*4]
    inc     dword [rbx + rax*4]
    inc     ecx
    jmp     .cnt

    xor     r8d, r8d
    xor     ecx, ecx
.sum:
    mov     ecx, 0
    xor     r9d, r9d
.sl:
    cmp     ecx, MAXK
    jge     .done
    mov     eax, [rbx + rcx*4]
    test    eax, eax
    jz      .next
    lea     r10d, [ecx + 1]
    ; groups = (eax + r10 - 1) / r10
    lea     edx, [rax + r10 - 1]
    mov     eax, edx
    xor     edx, edx
    div     r10d
    imul    eax, r10d
    add     r9d, eax
.next:
    inc     ecx
    jmp     .sl
.done:
    mov     eax, r9d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits