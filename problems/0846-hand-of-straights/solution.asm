; LeetCode 846. Hand of Straights
; bool isNStraightHand(int* hand, int handSize, int groupSize)
;
; 排序后贪心：每次从最小未用的牌开始，依次补齐 groupSize 张连续且未使用的牌。

%define MAXN 100000

section .bss
align 4
used: resb MAXN

section .text
global isNStraightHand
isNStraightHand:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx

    mov     eax, r12d
    xor     edx, edx
    div     r13d
    test    edx, edx
    jnz     .no

    ; 插入排序
    mov     ecx, 1
.sort_i:
    cmp     ecx, r12d
    jge     .sorted
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    lea     r8d, [ecx - 1]
.sort_j:
    test    r8d, r8d
    js      .place
    movsxd  rax, r8d
    mov     r9d, [rbx + rax*4]
    cmp     r9d, edx
    jle     .place
    mov     [rbx + rax*4 + 4], r9d
    dec     r8d
    jmp     .sort_j
.place:
    lea     eax, [r8d + 1]
    movsxd  rax, eax
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .sort_i
.sorted:

    lea     rsi, [rel used]
    xor     eax, eax
    mov     ecx, r12d
.clr:
    test    ecx, ecx
    jz      .clrd
    mov     byte [rsi], 0
    inc     rsi
    dec     ecx
    jmp     .clr
.clrd:
    lea     rsi, [rel used]
    xor     r14d, r14d         ; i
.main:
    cmp     r14d, r12d
    jge     .yes
    movsxd  rax, r14d
    cmp     byte [rsi + rax], 0
    jne     .i_next
    mov     byte [rsi + rax], 1
    mov     r10d, [rbx + rax*4]  ; v
    mov     r15d, 1
.group:
    cmp     r15d, r13d
    jge     .i_next
    lea     r11d, [r10d + r15d]  ; 目标值
    lea     ecx, [r14d + 1]      ; 搜索起点
.find:
    cmp     ecx, r12d
    jge     .no
    movsxd  rax, ecx
    cmp     byte [rsi + rax], 0
    jne     .fn
    mov     edx, [rbx + rax*4]
    cmp     edx, r11d
    je      .take
    jl      .fn
    jmp     .no                ; 已超过目标值
.fn:
    inc     ecx
    jmp     .find
.take:
    mov     byte [rsi + rax], 1
    inc     r15d
    jmp     .group
.i_next:
    inc     r14d
    jmp     .main
.yes:
    mov     eax, 1
    jmp     .out
.no:
    xor     eax, eax
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits