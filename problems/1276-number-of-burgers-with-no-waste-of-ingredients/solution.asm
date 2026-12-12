; LeetCode 1276. Number of Burgers with No Waste of Ingredients
; int* numOfBurgers(int tomatoSlices, int cheeseSlices, int* returnSize)
;
; jumbo + small = cheese，4*jumbo + 2*small = tomato
;   => jumbo = (tomato - 2*cheese) / 2，small = cheese - jumbo

extern malloc

section .text
global numOfBurgers
numOfBurgers:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 16

    mov     ebx, edi                  ; tomato
    mov     r12d, esi                 ; cheese
    mov     r13, rdx                  ; returnSize

    mov     eax, r12d
    add     eax, eax
    mov     edx, ebx
    sub     edx, eax                  ; d = tomato - 2*cheese
    js      .fail
    test    edx, 1
    jnz     .fail
    sar     edx, 1                    ; jumbo
    mov     ecx, r12d
    sub     ecx, edx                  ; small
    js      .fail

    mov     [rsp], edx
    mov     [rsp+4], ecx
    mov     edi, 8
    call    malloc wrt ..plt
    mov     edx, [rsp]
    mov     ecx, [rsp+4]
    mov     [rax], edx
    mov     [rax+4], ecx
    mov     dword [r13], 2
    add     rsp, 16
    pop     r13
    pop     r12
    pop     rbx
    ret

.fail:
    mov     dword [r13], 0
    xor     eax, eax
    add     rsp, 16
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits