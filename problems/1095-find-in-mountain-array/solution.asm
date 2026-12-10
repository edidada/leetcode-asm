; LeetCode 1095. Find in Mountain Array
; int findInMountainArray(int target, MountainArray* mountainArr)
;
; 先用二分找山顶（比较 mid 与 mid+1 的值），
; 再在左半段（升序）二分找 target，找不到就去右半段（降序）二分。

section .bss
align 4
fm_tmp: resd 4

section .text
global findInMountainArray
findInMountainArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12, rsi
    mov     rdi, r12
    call    ma_len
    mov     r13d, eax

    xor     r14d, r14d
    mov     ebp, r13d
    dec     ebp
.bs1:
    cmp     r14d, ebp
    jge     .pk
    lea     eax, [r14d + ebp]
    shr     eax, 1
    mov     r15d, eax
    mov     rdi, r12
    mov     esi, r15d
    call    ma_get
    mov     [rsp + 0], eax
    mov     rdi, r12
    lea     esi, [r15d + 1]
    call    ma_get
    mov     ecx, [rsp + 0]
    cmp     ecx, eax
    jl      .up
    mov     ebp, r15d
    jmp     .bs1
.up:
    lea     r14d, [r15d + 1]
    jmp     .bs1
.pk:
    mov     r14d, ebp

    xor     r15d, r15d
    mov     ebp, r14d
.l1:
    cmp     r15d, ebp
    jg      .l1d
    lea     eax, [r15d + ebp]
    shr     eax, 1
    mov     [rsp + 8], eax
    mov     rdi, r12
    mov     esi, eax
    call    ma_get
    mov     ecx, [rsp + 8]
    cmp     eax, ebx
    jl      .l1lo
    jg      .l1hi
    mov     eax, ecx
    jmp     .ret
.l1lo:
    lea     r15d, [ecx + 1]
    jmp     .l1
.l1hi:
    lea     ebp, [ecx - 1]
    jmp     .l1
.l1d:
    lea     r15d, [r14d + 1]
    mov     ebp, r13d
    dec     ebp
.l2:
    cmp     r15d, ebp
    jg      .nf
    lea     eax, [r15d + ebp]
    shr     eax, 1
    mov     [rsp + 8], eax
    mov     rdi, r12
    mov     esi, eax
    call    ma_get
    mov     ecx, [rsp + 8]
    cmp     eax, ebx
    jg      .l2lo
    jl      .l2hi
    mov     eax, ecx
    jmp     .ret
.l2lo:
    lea     r15d, [ecx + 1]
    jmp     .l2
.l2hi:
    lea     ebp, [ecx - 1]
    jmp     .l2
.nf:
    mov     eax, -1
.ret:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; int ma_get(MountainArray* a, int i) —— 尾调用接口里的 get
ma_get:
    mov     rax, [rdi + 16]
    jmp     rax

; int ma_len(MountainArray* a) —— 尾调用接口里的 length
ma_len:
    mov     rax, [rdi + 24]
    jmp     rax

section .note.GNU-stack noalloc noexec nowrite progbits