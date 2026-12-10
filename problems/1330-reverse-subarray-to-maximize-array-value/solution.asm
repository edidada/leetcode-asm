; LeetCode 1330. Reverse Subarray To Maximize Array Value
; int maxValueAfterReverse(int* nums, int numsSize)
;
; 记 base = Σ|a[i]-a[i-1]|。翻转 [i,j] 的增量只与边界有关：
;   翻转前缀/后缀可 O(1) 算，内部翻转的最大增量是 2*(max(min(a[i-1],a[i])) - min(max(a[i-1],a[i])))。

%macro ABS64 1
    mov     r11, %1
    sar     r11, 63
    xor     %1, r11
    sub     %1, r11
%endmacro

section .text
global maxValueAfterReverse
maxValueAfterReverse:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    cmp     r12d, 2
    jge     .go
    xor     eax, eax
    jmp     .ret
.go:
    xor     r13, r13                  ; base
    mov     ecx, 1
.bl:
    cmp     ecx, r12d
    jge     .bd
    movsxd  rax, dword [rbx + rcx*4]
    movsxd  rdx, dword [rbx + rcx*4 - 4]
    sub     rax, rdx
    ABS64   rax
    add     r13, rax
    inc     ecx
    jmp     .bl
.bd:
    mov     [rsp], r13                ; base
    mov     qword [rsp+8], 0          ; res
    mov     rax, 0x8000000000000000
    mov     [rsp+16], rax             ; maxLo
    mov     rax, 0x7fffffffffffffff
    mov     [rsp+24], rax             ; minHi

    mov     ecx, 1
.li:
    cmp     ecx, r12d
    jge     .ld
    movsxd  r14, dword [rbx + rcx*4]        ; a[i]
    movsxd  r15, dword [rbx + rcx*4 - 4]    ; a[i-1]

    ; d = |a[i]-a[i-1]|
    mov     r9, r14
    sub     r9, r15
    ABS64   r9

    ; cand1 = |a[0]-a[i]| - d
    movsxd  rax, dword [rbx]
    mov     r10, rax
    sub     r10, r14
    ABS64   r10
    sub     r10, r9
    cmp     r10, [rsp+8]
    jle     .c1
    mov     [rsp+8], r10
.c1:
    ; cand2 = |a[n-1]-a[i-1]| - d
    mov     edx, r12d
    dec     edx
    movsxd  rax, dword [rbx + rdx*4]
    mov     r10, rax
    sub     r10, r15
    ABS64   r10
    sub     r10, r9
    cmp     r10, [rsp+8]
    jle     .c2
    mov     [rsp+8], r10
.c2:
    ; lo = min(a[i],a[i-1]), hi = max
    mov     rax, r14
    mov     rdx, r15
    cmp     rax, rdx
    jle     .ord
    xchg    rax, rdx
.ord:
    cmp     rax, [rsp+16]
    jle     .ml
    mov     [rsp+16], rax
.ml:
    cmp     rdx, [rsp+24]
    jge     .mh
    mov     [rsp+24], rdx
.mh:
    inc     ecx
    jmp     .li

.ld:
    mov     rax, [rsp+16]
    sub     rax, [rsp+24]
    add     rax, rax                  ; 2*(maxLo - minHi)
    cmp     rax, [rsp+8]
    jle     .fd
    mov     [rsp+8], rax
.fd:
    mov     rax, [rsp]
    add     rax, [rsp+8]
.ret:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits