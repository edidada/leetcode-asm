; LeetCode 3741. Minimum Distance Between Three Equal Elements II
; int minimumDistance(int *nums, int numsSize)
; 三个下标 i<j<k 的距离恒等于 2*(k-i)，所以对每个值只保留最近出现的两个下标，
; 遇到第三个时用 (k - i) 更新答案；只需考虑「连续三个」。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
last_idx:   resd 100002
prev_idx:   resd 100002

section .text
global minimumDistance
minimumDistance:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    lea     r11, [rel last_idx]
    lea     rbx, [rel prev_idx]
    mov     r10, 0x7fffffff         ; best
    xor     ecx, ecx
.loop:
    cmp     ecx, r13d
    jge     .finish
    movsxd  rax, dword [r12 + rcx*4]
    mov     edx, dword [rbx + rax*4]   ; 上上个（存的是 index+1）
    test    edx, edx
    jz      .shift
    mov     r8d, ecx
    inc     r8d
    sub     r8d, edx                   ; k - i
    cmp     r8d, r10d
    jge     .shift
    mov     r10d, r8d
.shift:
    mov     edx, dword [r11 + rax*4]
    mov     dword [rbx + rax*4], edx
    mov     r8d, ecx
    inc     r8d
    mov     dword [r11 + rax*4], r8d
    inc     ecx
    jmp     .loop

.finish:
    xor     ecx, ecx
.clean:
    cmp     ecx, r13d
    jge     .answer
    movsxd  rax, dword [r12 + rcx*4]
    mov     dword [r11 + rax*4], 0
    mov     dword [rbx + rax*4], 0
    inc     ecx
    jmp     .clean

.answer:
    mov     eax, -1
    cmp     r10d, 0x7fffffff
    je      .ret
    lea     eax, [r10 + r10]        ; 2 * (k - i)
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
