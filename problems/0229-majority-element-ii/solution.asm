; LeetCode 229. Majority Element II
; int *majorityElement2(int *nums, int numsSize, int *returnSize)
; 双候选投票 + 复核。
;
; System V AMD64 ABI: rdi = nums, esi = n, rdx = returnSize

default rel

section .bss
align 4
me_res:
    resd 3

section .text
global majorityElement2
majorityElement2:
    push    rbx
    push    rbp
    push    r12
    mov     r12, rdx
    mov     dword [r12], 0
    lea     r11, [rel me_res]
    mov     r8d, -1
    mov     r9d, -1
    xor     ebx, ebx
    xor     ebp, ebp
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .verify_setup
    mov     eax, dword [rdi + rcx * 4]
    cmp     ebx, 0
    jne     .chk1
    mov     r8d, eax
    mov     ebx, 1
    jmp     .next
.chk1:
    cmp     eax, r8d
    jne     .chk2
    inc     ebx
    jmp     .next
.chk2:
    cmp     ebp, 0
    jne     .chk3
    mov     r9d, eax
    mov     ebp, 1
    jmp     .next
.chk3:
    cmp     eax, r9d
    jne     .dec
    inc     ebp
    jmp     .next
.dec:
    dec     ebx
    dec     ebp
.next:
    inc     ecx
    jmp     .loop
.verify_setup:
    mov     eax, esi
    xor     edx, edx
    mov     r10d, 3
    div     r10d
    mov     r10d, eax
    xor     edx, edx
    xor     ecx, ecx
.c1:
    cmp     ecx, esi
    jge     .check_c1
    cmp     dword [rdi + rcx * 4], r8d
    jne     .c1_next
    inc     edx
.c1_next:
    inc     ecx
    jmp     .c1
.check_c1:
    cmp     edx, r10d
    jle     .skip1
    mov     dword [r11], r8d
    mov     ecx, dword [r12]
    inc     ecx
    mov     dword [r12], ecx
.skip1:
    xor     ecx, ecx
    xor     edx, edx
.c2:
    cmp     ecx, esi
    jge     .check_c2
    cmp     dword [rdi + rcx * 4], r9d
    jne     .c2_next
    inc     edx
.c2_next:
    inc     ecx
    jmp     .c2
.check_c2:
    cmp     edx, r10d
    jle     .out
    cmp     r9d, r8d
    je      .out
    mov     ecx, dword [r12]
    mov     dword [r11 + rcx * 4], r9d
    inc     ecx
    mov     dword [r12], ecx
.out:
    mov     rax, r11
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
