; LeetCode 2788. Split Strings by Separator
; char **splitWordsBySeparator(char **words, int wordsSize, char separator, int *returnSize)
; 逐个字符串按分隔符切开，跳过空片段，把每个片段拷进静态字符池后收集指针。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, dl = separator, rcx = returnSize

default rel

section .bss
align 8
sw_pool: resb 40000
sw_ptrs: resq 4000

section .text
global splitWordsBySeparator
splitWordsBySeparator:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; words
    mov     r13d, esi               ; n
    movzx   r14d, dl                ; separator
    mov     r15, rcx                ; returnSize
    lea     rbp, [rel sw_pool]      ; 字符池游标
    lea     rbx, [rel sw_ptrs]      ; 指针数组
    xor     r11d, r11d              ; 片段个数
    xor     r10d, r10d              ; 词下标

.word:
    cmp     r10d, r13d
    jge     .done
    movsxd  rax, r10d
    mov     rsi, [r12 + rax*8]      ; 当前词
    xor     ecx, ecx                ; 片段起点
    xor     edx, edx                ; 扫描位置

.char:
    movzx   eax, byte [rsi + rdx]
    test    eax, eax
    jz      .flush_end
    cmp     eax, r14d
    jne     .advance
    ; 遇到分隔符：输出 [rcx, rdx) 片段
    cmp     edx, ecx
    jle     .skipempty
    call    emit
.skipempty:
    lea     ecx, [edx + 1]
.advance:
    inc     edx
    jmp     .char

.flush_end:
    cmp     edx, ecx
    jle     .nextword
    call    emit
.nextword:
    inc     r10d
    jmp     .word

.done:
    mov     [r15], r11d
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 把 [rcx, rdx) 拷到字符池：rsi 是源串，r11d 是已有片段数
emit:
    movsxd  rax, r11d
    mov     [rbx + rax*8], rbp      ; 记录片段起点
    inc     r11d
    mov     r8d, ecx                ; 源偏移
.copy:
    cmp     r8d, edx
    jge     .tail
    movsxd  rax, r8d
    movzx   r9d, byte [rsi + rax]
    mov     [rbp], r9b
    inc     rbp
    inc     r8d
    jmp     .copy
.tail:
    mov     byte [rbp], 0
    inc     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits