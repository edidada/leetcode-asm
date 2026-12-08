; LeetCode 3447. Assign Elements to Groups with Constraints
; int *assignElements(int *groups, int groupsSize, int *elements,
;                     int elementsSize, int *returnSize)
; For every element value v, mark all multiples of v that have not been
; covered yet.  Processing elements in index order guarantees the smallest
; index is stored first.  Duplicate element values can be skipped safely.
;
; System V AMD64 ABI: rdi = groups, esi = groupsSize, rdx = elements,
;                      ecx = elementsSize, r8 = returnSize

default rel

section .bss
align 4
ae_best:
    resd 100005
ae_out:
    resd 100000
ae_seen:
    resb 100005

section .text
global assignElements
assignElements:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; groups
    mov     r13d, esi               ; groupsSize
    mov     r14, rdx                ; elements
    mov     r15d, ecx               ; elementsSize
    mov     rbp, r8                 ; returnSize

    ; maxGroup
    xor     ebx, ebx
    xor     ecx, ecx
.max_loop:
    cmp     ecx, r13d
    jge     .max_done
    mov     eax, dword [r12 + rcx*4]
    cmp     eax, ebx
    cmovg   ebx, eax
    inc     ecx
    jmp     .max_loop
.max_done:

    lea     r8, [rel ae_best]
    lea     r9, [rel ae_seen]
    xor     ecx, ecx
.init:
    cmp     ecx, ebx
    jg      .init_done
    mov     dword [r8 + rcx*4], -1
    mov     byte [r9 + rcx], 0
    inc     ecx
    jmp     .init
.init_done:

    xor     ecx, ecx                ; element index
.elem_loop:
    cmp     ecx, r15d
    jge     .elements_done
    mov     eax, dword [r14 + rcx*4]
    test    eax, eax
    jle     .next_elem
    cmp     eax, ebx
    jg      .next_elem
    cmp     byte [r9 + rax], 0
    jne     .next_elem
    mov     byte [r9 + rax], 1

    mov     edx, eax                ; m = v
.multiple_loop:
    cmp     edx, ebx
    jg      .next_elem
    cmp     dword [r8 + rdx*4], -1
    jne     .skip_multiple
    mov     dword [r8 + rdx*4], ecx
.skip_multiple:
    add     edx, eax
    jmp     .multiple_loop

.next_elem:
    inc     ecx
    jmp     .elem_loop
.elements_done:

    lea     r9, [rel ae_out]
    xor     ecx, ecx
.out_loop:
    cmp     ecx, r13d
    jge     .out_done
    mov     eax, dword [r12 + rcx*4]
    mov     eax, dword [r8 + rax*4]
    mov     dword [r9 + rcx*4], eax
    inc     ecx
    jmp     .out_loop
.out_done:

    mov     dword [rbp], r13d
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
