; LeetCode 3718. Smallest Missing Multiple of K
; int missingMultiple(int* nums, int numsSize, int k)
;
default rel

section .bss
align 4
mk8:    resd 100005

section .text
global missingMultiple
missingMultiple:
    push    rbx
    mov     rbx, rdi
    lea     rdi, [rel mk8]
    mov     ecx, 100005
    xor     eax, eax
    rep stosd
    lea     rdi, [rel mk8]
    xor     ecx, ecx
.mk:
    cmp     ecx, esi
    jge     .mkd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    movsxd  rax, eax
    mov     dword [rdi + rax*4], 1
    inc     ecx
    jmp     .mk
.mkd:
    mov     ecx, edx
.find:
    movsxd  rax, ecx
    cmp     dword [rdi + rax*4], 0
    je      .fin
    add     ecx, edx
    jmp     .find
.fin:
    mov     eax, ecx
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
