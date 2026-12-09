; LeetCode 3843. First Element with Unique Frequency
; int firstUniqueFreq(int *nums, int numsSize)
; 排序后统计每个值出现次数，再统计「频次」出现次数，
; 最后从左到右找第一个其频次全局唯一的元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 8
fu_buf:     resd 100005
fu_val:     resd 100005
fu_freq:    resd 100005
fu_ff:      resd 100005

section .text
sift_int:
    lea     eax, [r9 + r9 + 1]
    cmp     eax, r10d
    jge     .done
    lea     edx, [rax + 1]
    cmp     edx, r10d
    jge     .cmp
    mov     ecx, [rdi + rax*4]
    mov     r11d, [rdi + rdx*4]
    cmp     ecx, r11d
    jge     .cmp
    mov     eax, edx
.cmp:
    mov     ecx, [rdi + rax*4]
    mov     edx, [rdi + r9*4]
    cmp     edx, ecx
    jge     .done
    mov     [rdi + r9*4], ecx
    mov     [rdi + rax*4], edx
    mov     r9d, eax
    jmp     sift_int
.done:
    ret

sort_ints:
    push    rbx
    mov     r8d, esi
    shr     r8d, 1
    dec     r8d
.build:
    test    r8d, r8d
    js      .prep
    mov     r9d, r8d
    mov     r10d, esi
    call    sift_int
    dec     r8d
    jmp     .build
.prep:
    mov     r8d, esi
    dec     r8d
.extract:
    test    r8d, r8d
    jle     .fin
    mov     eax, [rdi]
    mov     ecx, [rdi + r8*4]
    mov     [rdi], ecx
    mov     [rdi + r8*4], eax
    xor     r9d, r9d
    mov     r10d, r8d
    call    sift_int
    dec     r8d
    jmp     .extract
.fin:
    pop     rbx
    ret

global firstUniqueFreq
firstUniqueFreq:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    lea     r14, [rel fu_buf]
    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .sort
    mov     eax, [r12 + rcx*4]
    mov     [r14 + rcx*4], eax
    inc     ecx
    jmp     .copy
.sort:
    mov     rdi, r14
    mov     esi, r13d
    call    sort_ints

    ; 分块统计
    lea     r15, [rel fu_val]
    lea     rbx, [rel fu_freq]
    xor     r8d, r8d                ; 块数 m
    xor     ecx, ecx
.block:
    cmp     ecx, r13d
    jge     .ff
    mov     edx, [r14 + rcx*4]      ; 当前值
    xor     r9d, r9d                ; 计数
.cnt:
    cmp     ecx, r13d
    jge     .store
    cmp     edx, [r14 + rcx*4]
    jne     .store
    inc     r9d
    inc     ecx
    jmp     .cnt
.store:
    movsxd  rax, r8d
    mov     dword [r15 + rax*4], edx
    mov     dword [rbx + rax*4], r9d
    inc     r8d
    jmp     .block

.ff:
    lea     r11, [rel fu_ff]
    xor     eax, eax
.ffclr:
    cmp     eax, r13d
    jg      .ffadd
    mov     dword [r11 + rax*4], 0
    inc     eax
    jmp     .ffclr
.ffadd:
    xor     ecx, ecx
.ffloop:
    cmp     ecx, r8d
    jge     .scan
    movsxd  rax, ecx
    movsxd  rdx, dword [rbx + rax*4]
    inc     dword [r11 + rdx*4]
    inc     ecx
    jmp     .ffloop

.scan:
    xor     ecx, ecx                ; 从左到右
.each:
    cmp     ecx, r13d
    jge     .none
    mov     r9d, [r12 + rcx*4]      ; 值 v
    ; 二分查找该值所在块
    xor     eax, eax
    mov     edx, r8d
    dec     edx
.find:
    cmp     eax, edx
    jg      .next
    mov     edi, eax
    add     edi, edx
    shr     edi, 1
    movsxd  rdi, edi
    mov     esi, [r15 + rdi*4]
    cmp     esi, r9d
    jl      .right
    jg      .left
    movsxd  rsi, dword [rbx + rdi*4]
    cmp     dword [r11 + rsi*4], 1
    je      .found
    jmp     .next
.right:
    lea     eax, [rdi + 1]
    jmp     .find
.left:
    lea     edx, [rdi - 1]
    jmp     .find
.next:
    inc     ecx
    jmp     .each
.found:
    mov     eax, r9d
    jmp     .out
.none:
    mov     eax, -1
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits