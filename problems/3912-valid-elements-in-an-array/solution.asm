; LeetCode 3912. Valid Elements in an Array
; int *findValidElements(int *nums, int numsSize, int *returnSize)
; 元素有效 = 严格大于左侧所有元素 或 严格大于右侧所有元素。
; 先做后缀最大值，再从左扫描并维护「不含当前的前缀最大值」。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 8
ve_suf:     resd 100005
ve_out:     resd 100005

section .text
global findValidElements
findValidElements:
    push    rbx
    push    r12
    push    r13

    mov     r12, rdx                ; returnSize
    lea     r13, [rel ve_suf]
    mov     eax, esi
    dec     eax
    mov     r9d, 0x80000000
.suf:
    test    eax, eax
    js      .scan
    movsxd  r10, eax
    mov     r11d, [rdi + r10*4]
    cmp     r11d, r9d
    jle     .keep
    mov     r9d, r11d
.keep:
    mov     [r13 + r10*4], r9d
    dec     eax
    jmp     .suf
.scan:
    lea     rbx, [rel ve_out]
    mov     r9d, 0x80000000         ; 不含当前的前缀最大值
    xor     ecx, ecx
    xor     r8d, r8d                ; 输出个数
.each:
    cmp     ecx, esi
    jge     .done
    movsxd  r10, ecx
    mov     r11d, [rdi + r10*4]
    cmp     r11d, r9d
    jg      .valid
    lea     eax, [rcx + 1]
    cmp     eax, esi
    jge     .valid                  ; 右侧为空，自动有效
    movsxd  rax, eax
    cmp     r11d, [r13 + rax*4]
    jle     .next
.valid:
    movsxd  rax, r8d
    mov     [rbx + rax*4], r11d
    inc     r8d
.next:
    cmp     r11d, r9d
    jle     .kept
    mov     r9d, r11d
.kept:
    inc     ecx
    jmp     .each
.done:
    mov     [r12], r8d
    mov     rax, rbx
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits