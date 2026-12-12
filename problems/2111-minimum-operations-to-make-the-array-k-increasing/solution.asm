; LeetCode 2111. Minimum Operations to Make the Array K-Increasing
; int kIncreasing(int* arr, int arrSize, int k)
;
; arr 对 k 递增 <=> 每个模 k 同余子序列自身非递减。
; 每个子序列保留最长非递减子序列（耐心排序 + upper_bound），其余元素必须修改。

section .bss
tail11: resd 100005

section .text
global kIncreasing
kIncreasing:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     rbx, rdi                 ; arr
    mov     r12d, esi                ; n
    mov     r13d, edx                ; k
    xor     r15d, r15d               ; 保留总数
    xor     ebp, ebp                 ; r = 0..k-1
.rloop:
    cmp     ebp, r13d
    jge     .done
    xor     r14d, r14d               ; len = 0
    mov     r8d, ebp                 ; idx
.idx:
    cmp     r8d, r12d
    jge     .idxd
    movsxd  rax, r8d
    mov     r11d, [rbx + rax*4]      ; val
    ; upper_bound: 第一个 > val 的位置
    xor     r9d, r9d                 ; lo
    mov     r10d, r14d               ; hi
.bs:
    cmp     r9d, r10d
    jge     .bsd
    mov     eax, r9d
    add     eax, r10d
    shr     eax, 1                   ; mid
    movsxd  rcx, eax
    lea     rdx, [rel tail11]
    cmp     dword [rdx + rcx*4], r11d
    jle     .go_right
    mov     r10d, eax
    jmp     .bs
.go_right:
    lea     r9d, [eax + 1]
    jmp     .bs
.bsd:
    lea     rdx, [rel tail11]
    movsxd  rcx, r9d
    mov     [rdx + rcx*4], r11d
    cmp     r9d, r14d
    jl      .nolen
    inc     r14d
.nolen:
    add     r8d, r13d
    jmp     .idx
.idxd:
    add     r15d, r14d
    inc     ebp
    jmp     .rloop
.done:
    mov     eax, r12d
    sub     eax, r15d
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
