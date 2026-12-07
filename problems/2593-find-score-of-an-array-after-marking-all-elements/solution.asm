; LeetCode 2593. Find Score of an Array After Marking All Elements
; long long findScore(int *nums, int numsSize)
; 把 (value, index) 打包成 64 位键并升序排序。依次取出未标记的最小元素，
; 累加其值，并标记它自己和左右相邻下标。键 = (value << 17) | index。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .bss
align 8
fs_arr:
    resq 100005
fs_mark:
    resb 100005

section .text
global findScore
findScore:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel fs_arr]

    xor     ecx, ecx
.build:
    cmp     ecx, r13d
    jge     .built
    movsxd  rax, dword [r12 + rcx*4]
    shl     rax, 17
    mov     edx, ecx
    add     rax, rdx                ; (value << 17) + index
    mov     qword [r14 + rcx*8], rax
    inc     ecx
    jmp     .build
.built:
    lea     r15, [rel fs_mark]
    xor     ecx, ecx
.zero_mark:
    cmp     ecx, r13d
    jge     .zero_done
    mov     byte [r15 + rcx], 0
    inc     ecx
    jmp     .zero_mark
.zero_done:
    mov     rdi, r14
    mov     esi, r13d
    call    hs64_sort

    xor     ebx, ebx                ; 得分
    xor     ebp, ebp                ; 排序后下标
.scan:
    cmp     ebp, r13d
    jge     .done
    mov     rax, qword [r14 + rbp*8]
    mov     ecx, eax
    and     ecx, 131071             ; index
    cmp     byte [r15 + rcx], 0
    jne     .next
    mov     rdx, rax
    shr     rdx, 17                 ; value
    add     rbx, rdx
    mov     byte [r15 + rcx], 1
    mov     edx, ecx
    dec     edx
    cmp     edx, 0
    jl      .skip_left
    mov     byte [r15 + rdx], 1
.skip_left:
    mov     edx, ecx
    inc     edx
    cmp     edx, r13d
    jge     .next
    mov     byte [r15 + rdx], 1
.next:
    inc     ebp
    jmp     .scan
.done:
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; hs64_sift(long long *a, int n, int i) —— 大顶堆下沉
hs64_sift:
    mov     esi, esi
    mov     edx, edx
.outer:
    mov     eax, edx
    add     eax, eax
    inc     eax
    cmp     eax, esi
    jge     .done
    mov     r8d, eax
    lea     r9d, [rax + 1]
    cmp     r9d, esi
    jge     .cmp
    mov     r10, qword [rdi + r9*8]
    mov     r11, qword [rdi + rax*8]
    cmp     r10, r11
    jle     .cmp
    mov     r8d, r9d
.cmp:
    mov     r10, qword [rdi + rdx*8]
    mov     r11, qword [rdi + r8*8]
    cmp     r11, r10
    jle     .done
    mov     qword [rdi + rdx*8], r11
    mov     qword [rdi + r8*8], r10
    mov     edx, r8d
    jmp     .outer
.done:
    ret

; hs64_sort(long long *a, int n) —— 原地堆排序（升序）
hs64_sort:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    mov     ebx, r13d
    sar     ebx, 1
    dec     ebx
.build:
    cmp     ebx, 0
    jl      .built
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, ebx
    call    hs64_sift
    dec     ebx
    jmp     .build
.built:
    mov     ebp, r13d
    dec     ebp
.extract:
    cmp     ebp, 0
    jle     .done
    mov     rax, qword [r12]
    mov     rcx, qword [r12 + rbp*8]
    mov     qword [r12], rcx
    mov     qword [r12 + rbp*8], rax
    mov     rdi, r12
    mov     esi, ebp
    xor     edx, edx
    call    hs64_sift
    dec     ebp
    jmp     .extract
.done:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
