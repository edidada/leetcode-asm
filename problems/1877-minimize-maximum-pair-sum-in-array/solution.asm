; LeetCode 1877. Minimize Maximum Pair Sum in Array
; int minPairSum(int *nums, int numsSize)
; 升序排序后，把最小元素与最大元素配对、次小与次大配对……
; 所有配对和中的最大值即为答案。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text

; heapsort: rdi = int 数组, esi = 长度
hs_sort:
    cmp     esi, 1
    jle     .ret
    mov     r8d, esi
    sar     r8d, 1
    dec     r8d
.build:
    test    r8d, r8d
    js      .built
    mov     r9d, r8d
    mov     r10d, esi
    call    .sift
    dec     r8d
    jmp     .build
.built:
    mov     r8d, esi
    dec     r8d
.extract:
    test    r8d, r8d
    jle     .ret
    mov     eax, dword [rdi]
    mov     ecx, dword [rdi + r8*4]
    mov     dword [rdi], ecx
    mov     dword [rdi + r8*4], eax
    xor     r9d, r9d
    mov     r10d, r8d
    call    .sift
    dec     r8d
    jmp     .extract
.ret:
    ret

; 下沉：r9d = 根, r10d = 元素个数
.sift:
    lea     eax, [r9 + r9 + 1]
.sift_loop:
    cmp     eax, r10d
    jge     .sift_done
    lea     ecx, [rax + 1]
    cmp     ecx, r10d
    jge     .no_right
    mov     edx, dword [rdi + rax*4]
    cmp     edx, dword [rdi + rcx*4]
    jge     .no_right
    mov     eax, ecx
.no_right:
    mov     edx, dword [rdi + r9*4]
    cmp     edx, dword [rdi + rax*4]
    jge     .sift_done
    mov     r11d, dword [rdi + rax*4]
    mov     dword [rdi + r9*4], r11d
    mov     dword [rdi + rax*4], edx
    mov     r9d, eax
    lea     eax, [r9 + r9 + 1]
    jmp     .sift_loop
.sift_done:
    ret

global minPairSum
minPairSum:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     r12, rdi
    mov     r14d, esi

    mov     rdi, r12
    mov     esi, r14d
    call    hs_sort

    xor     ebx, ebx                ; 最大配对和
    xor     ecx, ecx
    mov     r13d, r14d
    shr     r13d, 1
.loop:
    cmp     ecx, r13d
    jge     .done
    mov     eax, dword [r12 + rcx*4]
    lea     edx, [r14 - 1]
    sub     edx, ecx
    add     eax, dword [r12 + rdx*4]
    cmp     eax, ebx
    jle     .next
    mov     ebx, eax
.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, ebx
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
