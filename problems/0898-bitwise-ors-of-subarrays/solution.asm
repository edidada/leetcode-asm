; LeetCode 898. Bitwise ORs of Subarrays
default rel
section .bss
buf898: resd 500500
section .text
global subarrayBitwiseORs
extern qsort

; int subarrayBitwiseORs(int *arr, int arrSize)
; 直接枚举所有子数组的按位或（n <= 1000），排序后统计不同值个数。
subarrayBitwiseORs:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12, rdi
    mov r13d, esi
    lea r15, [rel buf898]
    xor r14d, r14d
    xor ebx, ebx
.outer:
    cmp ebx, r13d
    jge .sort
    xor eax, eax
    mov ecx, ebx
.inner:
    cmp ecx, r13d
    jge .outer_next
    or eax, [r12 + rcx*4]
    mov [r15 + r14*4], eax
    inc r14d
    inc ecx
    jmp .inner
.outer_next:
    inc ebx
    jmp .outer
.sort:
    mov rdi, r15
    mov esi, r14d
    mov edx, 4
    lea rcx, [rel cmp898]
    call qsort wrt ..plt
    xor eax, eax
    test r14d, r14d
    jz .out
    mov eax, 1
    mov ecx, 1
.cnt:
    cmp ecx, r14d
    jge .out
    mov edx, [r15 + rcx*4]
    mov esi, [r15 + rcx*4 - 4]
    cmp edx, esi
    je .cnt_next
    inc eax
.cnt_next:
    inc ecx
    jmp .cnt
.out:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

; int cmp898(const void *a, const void *b)
cmp898:
    mov eax, [rdi]
    mov ecx, [rsi]
    xor edx, edx
    cmp eax, ecx
    je .eq
    mov edx, 1
    jg .out
    mov edx, -1
.eq:
.out:
    mov eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits