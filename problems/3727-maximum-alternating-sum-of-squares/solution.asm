; LeetCode 3727. Maximum Alternating Sum of Squares
; long long maximumAlternatingSum(int *nums, int numsSize)
; 按平方值升序后，最大的 ceil(n/2) 个放在正号位、最小的 floor(n/2) 个放在负号位即可取到最大值。
;
; System V AMD64 ABI

default rel

section .bss
align 8
as_cnt:
    resd 40002

section .text
global maximumAlternatingSum
maximumAlternatingSum:
    lea     r8, [rel as_cnt]
    xor     ecx, ecx
.zero:
    cmp     ecx, 40002
    jge     .count
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    jmp     .zero
.count:
    xor     ecx, ecx
.cnt:
    cmp     ecx, esi
    jge     .scan_setup
    mov     eax, dword [rdi + rcx * 4]
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx
    inc     dword [r8 + rax * 4]
    inc     ecx
    jmp     .cnt
.scan_setup:
    push    rbx
    mov     r9d, esi
    shr     r9d, 1
    xor     r10d, r10d
    xor     r11, r11
    xor     rbx, rbx
    xor     ecx, ecx
.scan:
    cmp     ecx, 40002
    jge     .done
    mov     eax, dword [r8 + rcx * 4]
    test    eax, eax
    jz      .scan_next
    mov     rdx, rcx
    imul    rdx, rdx
    mov     edi, r9d
    sub     edi, r10d
    test    edi, edi
    jle     .all_top
    cmp     eax, edi
    jl      .bottom_part
    mov     edi, eax
    imul    rdi, rdx
    add     r11, rdi
    add     r10d, eax
    jmp     .scan_next
.bottom_part:
    mov     edi, eax
    imul    rdi, rdx
    add     r11, rdi
    add     r10d, eax
    jmp     .scan_next
.all_top:
    mov     rdi, rax
    imul    rdi, rdx
    add     rbx, rdi
.scan_next:
    inc     ecx
    jmp     .scan
.done:
    mov     rax, rbx
    sub     rax, r11
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
