; LeetCode 837. New 21 Game
default rel
section .bss
dp837: resq 10005
section .text
global new21Game

; double new21Game(int n, int k, int maxPts)
; dp[i] 为得分 i 的概率，用长度为 maxPts 的滑动窗口维护「能一步走到 i」的概率和。
new21Game:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8
    mov r12d, edi              ; n
    mov r13d, esi              ; k
    mov r14d, edx              ; maxPts
    test r13d, r13d
    jz .one
    lea r15, [rel dp837]
    mov rax, 0x3FF0000000000000
    mov [r15], rax             ; dp[0] = 1.0
    movq xmm7, rax             ; window = 1.0
    mov ebx, 1
.loop:
    cmp ebx, r12d
    jg .sum
    movapd xmm0, xmm7
    cvtsi2sd xmm1, r14d
    divsd xmm0, xmm1
    movsd [r15 + rbx*8], xmm0
    cmp ebx, r13d
    jge .slide
    addsd xmm7, xmm0
.slide:
    mov eax, ebx
    sub eax, r14d
    js .next
    cmp eax, r13d
    jge .next
    subsd xmm7, [r15 + rax*8]
.next:
    inc ebx
    jmp .loop
.sum:
    xorpd xmm0, xmm0
    mov ebx, r13d
.sum_loop:
    cmp ebx, r12d
    jg .out
    addsd xmm0, [r15 + rbx*8]
    inc ebx
    jmp .sum_loop
.out:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.one:
    mov rax, 0x3FF0000000000000
    movq xmm0, rax
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits