; LeetCode 496. Next Greater Element I
; int *nextGreaterElement(int *nums1, int nums1Size, int *nums2, int nums2Size, int *returnSize)

default rel

extern malloc

section .text

global nextGreaterElement
nextGreaterElement:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     r15d, ecx
    mov     rbp, r8

    movsxd  rdi, r13d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     rbx, rax
    mov     [rbp], r13d

    xor     ecx, ecx
.outer:
    cmp     ecx, r13d
    jge     .done
    movsxd  r8, ecx
    mov     r9d, [r12 + r8*4]        ; value
    xor     r10d, r10d
.find:
    cmp     r10d, r15d
    jge     .none
    movsxd  rax, r10d
    cmp     [r14 + rax*4], r9d
    je      .scan
    inc     r10d
    jmp     .find
.scan:
    inc     r10d
.sloop:
    cmp     r10d, r15d
    jge     .none
    movsxd  rax, r10d
    mov     r11d, [r14 + rax*4]
    cmp     r11d, r9d
    jg      .hit
    inc     r10d
    jmp     .sloop
.hit:
    movsxd  rax, ecx
    mov     [rbx + rax*4], r11d
    jmp     .next
.none:
    movsxd  rax, ecx
    mov     dword [rbx + rax*4], -1
.next:
    inc     ecx
    jmp     .outer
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