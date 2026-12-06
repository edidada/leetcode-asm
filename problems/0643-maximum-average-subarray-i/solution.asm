; LeetCode 643. Maximum Average Subarray I
; double findMaxAverage(int *nums, int numsSize, int k)
; 定长滑动窗口维护窗口和，取最大和再除以 k。
;
; System V AMD64 ABI

default rel

section .text
global findMaxAverage
findMaxAverage:
    movsxd  r8, dword [rdi]
    mov     ecx, 1
.acc:
    cmp     ecx, edx
    jge     .acc_done
    movsxd  rax, dword [rdi + rcx * 4]
    add     r8, rax
    inc     ecx
    jmp     .acc
.acc_done:
    mov     r9, r8
    mov     ecx, edx
.slide:
    cmp     ecx, esi
    jge     .fin
    movsxd  rax, dword [rdi + rcx * 4]
    mov     r11d, ecx
    sub     r11d, edx
    movsxd  r10, dword [rdi + r11 * 4]
    sub     r8, r10
    add     r8, rax
    cmp     r8, r9
    jle     .next
    mov     r9, r8
.next:
    inc     ecx
    jmp     .slide
.fin:
    cvtsi2sd xmm0, r9
    mov     eax, edx
    cvtsi2sd xmm1, eax
    divsd   xmm0, xmm1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
