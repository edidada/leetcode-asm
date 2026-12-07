; LeetCode 2342. Max Sum of a Pair With Equal Sum of Digits
; int maximumSum(int *nums, int numsSize)
; 数位和的范围只有 0..81，用数组记录每个数位和下最大的两个数。
; 遍历时维护这两个值，若第二个数存在就用二者之和更新答案。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 4
ms_top:
    resd 164                        ; 82 组，每组两个 dword（最大值、次大值）

section .text
global maximumSum
maximumSum:
    push    r12
    mov     r12d, -1                ; best answer, -1 means no pair
    lea     r8, [rel ms_top]
    mov     rdx, r8
    xor     eax, eax
    mov     r10d, 164
.zero_top:
    mov     dword [rdx], eax
    add     rdx, 4
    dec     r10d
    jnz     .zero_top
    xor     ecx, ecx                ; index
.loop:
    cmp     ecx, esi
    jge     .done
    mov     r11d, [rdi + rcx*4]     ; value
    mov     eax, r11d
    xor     r9d, r9d                ; digit sum
.digits:
    test    eax, eax
    jz      .digits_done
    xor     edx, edx
    mov     r10d, 10
    div     r10d
    add     r9d, edx
    jmp     .digits
.digits_done:
    shl     r9d, 1                  ; key * 2 (每组两个 dword)
    mov     eax, [r8 + r9*4]        ; largest
    cmp     r11d, eax
    jle     .second
    mov     [r8 + r9*4 + 4], eax
    mov     [r8 + r9*4], r11d
    jmp     .score
.second:
    mov     eax, [r8 + r9*4 + 4]    ; second largest
    cmp     r11d, eax
    jle     .score
    mov     [r8 + r9*4 + 4], r11d
.score:
    mov     eax, [r8 + r9*4]
    mov     edx, [r8 + r9*4 + 4]
    test    edx, edx
    jz      .next
    add     eax, edx
    cmp     eax, r12d
    jle     .next
    mov     r12d, eax
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r12d
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
