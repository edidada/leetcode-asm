; LeetCode 452. Minimum Number of Arrows to Burst Balloons
; int findMinArrowShots(int **points, int n, int *colSize)
; 按区间右端点插入排序后贪心：当前 start > 上一支箭位置时新增一支。
;
; System V AMD64 ABI: rdi = points, esi = n, rdx = colSize, 返回值 eax

default rel

section .text
global findMinArrowShots
findMinArrowShots:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    test    r13d, r13d
    jle     .zero
    lea     r14, [rel st452]
    lea     r15, [rel en452]
    xor     ecx, ecx
.load:
    cmp     ecx, r13d
    jge     .loaded
    movsxd  rax, ecx
    mov     r8, [r12 + rax*8]
    mov     edx, [r8]
    mov     [r14 + rax*4], edx
    mov     edx, [r8 + 4]
    mov     [r15 + rax*4], edx
    inc     ecx
    jmp     .load
.loaded:
    mov     ecx, 1
.sort:
    cmp     ecx, r13d
    jge     .sorted
    movsxd  rax, ecx
    mov     edx, [r15 + rax*4]
    mov     r8d, [r14 + rax*4]
    mov     r9d, ecx
.ins:
    test    r9d, r9d
    jle     .insd
    movsxd  rax, r9d
    mov     r10d, [r15 + rax*4 - 4]
    cmp     r10d, edx
    jle     .insd
    mov     [r15 + rax*4], r10d
    mov     r11d, [r14 + rax*4 - 4]
    mov     [r14 + rax*4], r11d
    dec     r9d
    jmp     .ins
.insd:
    movsxd  rax, r9d
    mov     [r15 + rax*4], edx
    mov     [r14 + rax*4], r8d
    inc     ecx
    jmp     .sort
.sorted:
    mov     eax, 1
    mov     r8d, [r15]
    mov     ecx, 1
.scan:
    cmp     ecx, r13d
    jge     .done
    movsxd  rdx, ecx
    mov     r9d, [r14 + rdx*4]
    cmp     r9d, r8d
    jle     .next
    inc     eax
    mov     r8d, [r15 + rdx*4]
.next:
    inc     ecx
    jmp     .scan
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.zero:
    xor     eax, eax
    jmp     .done

section .bss
st452: resd 10005
en452: resd 10005

section .note.GNU-stack noalloc noexec nowrite progbits
