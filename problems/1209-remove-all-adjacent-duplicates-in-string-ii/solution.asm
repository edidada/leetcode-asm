; LeetCode 1209. Remove All Adjacent Duplicates in String II
; char* removeDuplicates(char* s, int k)
;
; 栈里存 (字符, 连续出现次数)。新字符与栈顶相同就累加，达到 k 就整体弹栈；
; 最后按栈内容展开覆盖回原缓冲区。原地改写，O(n)。

section .bss
align 8
rd_buf: resb 100005
rd_cnt: resd 100005

section .text
global removeDuplicates
removeDuplicates:
    push    rbx
    push    rbp
    push    r12
    push    r13

    mov     rbx, rdi                  ; s
    mov     ebp, esi                  ; k
    lea     r12, [rel rd_buf]
    lea     r13, [rel rd_cnt]
    xor     r8d, r8d                  ; top
    xor     ecx, ecx                  ; i

.loop:
    movzx   eax, byte [rbx + rcx]
    test    al, al
    je      .done
    test    r8d, r8d
    jz      .push
    lea     edx, [r8d - 1]
    movsxd  rdx, edx
    cmp     byte [r12 + rdx], al
    jne     .push
    inc     dword [r13 + rdx*4]
    jmp     .chk
.push:
    movsxd  rdx, r8d
    mov     [r12 + rdx], al
    mov     dword [r13 + rdx*4], 1
    inc     r8d
    movsxd  rdx, r8d
    dec     rdx
.chk:
    mov     r10d, [r13 + rdx*4]
    cmp     r10d, ebp
    jl      .next
    dec     r8d
.next:
    inc     ecx
    jmp     .loop

.done:
    xor     r9d, r9d                  ; 输出游标
    xor     ecx, ecx
.out:
    cmp     ecx, r8d
    jge     .outd
    movsxd  rdx, ecx
    movzx   eax, byte [r12 + rdx]
    mov     r10d, [r13 + rdx*4]
.o2:
    test    r10d, r10d
    jz      .o2d
    movsxd  r11, r9d
    mov     [rbx + r11], al
    inc     r9d
    dec     r10d
    jmp     .o2
.o2d:
    inc     ecx
    jmp     .out
.outd:
    movsxd  r11, r9d
    mov     byte [rbx + r11], 0
    mov     rax, rbx
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits