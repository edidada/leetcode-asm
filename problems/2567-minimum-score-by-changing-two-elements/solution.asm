; LeetCode 2567. Minimum Score by Changing Two Elements
; int minimizeSum(int* nums, int numsSize)
;
; 排序后最优解只可能是三种：改掉最大的两个、改掉最小的两个、或各改一个。

section .bss
b2567: resd 100005

section .text
global minimizeSum
minimizeSum:
    push    rbx
    push    r12
    mov     r12d, esi
    lea     rbx, [rel b2567]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    mov     rdi, rbx
    mov     esi, r12d
    call    sort_i32
    ; a[n-1]-a[2], a[n-2]-a[1], a[n-3]-a[0]
    movsxd  rax, r12d
    mov     r8d, [rbx + rax*4 - 4]  ; a[n-1]
    sub     r8d, [rbx + 8]          ; -a[2]
    mov     r9d, [rbx + rax*4 - 8]  ; a[n-2]
    sub     r9d, [rbx + 4]          ; -a[1]
    mov     r10d, [rbx + rax*4 - 12]; a[n-3]
    sub     r10d, [rbx]             ; -a[0]
    mov     eax, r8d
    cmp     r9d, eax
    jge     .m1
    mov     eax, r9d
.m1:
    cmp     r10d, eax
    jge     .m2
    mov     eax, r10d
.m2:
    pop     r12
    pop     rbx
    ret

; ---- 内部排序：int32 升序（堆排序），rdi = 数组，esi = 长度 ----
sort_i32:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, r12d
    sar     r13d, 1
.build:
    dec     r13d
    js      .bd
    mov     r14d, r13d
    mov     r15d, r12d
    call    .sift
    jmp     .build
.bd:
    mov     r13d, r12d
    dec     r13d
.sort:
    cmp     r13d, 0
    jle     .done
    movsxd  rax, r13d
    mov     ecx, [rbx]
    mov     edx, [rbx + rax*4]
    mov     [rbx], edx
    mov     [rbx + rax*4], ecx
    mov     r14d, 0
    mov     r15d, r13d
    call    .sift
    dec     r13d
    jmp     .sort
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret
.sift:
    mov     eax, r14d
    add     eax, eax
    inc     eax
    cmp     eax, r15d
    jge     .sret
    mov     r8d, eax
    lea     ecx, [rax + 1]
    cmp     ecx, r15d
    jge     .noc
    movsxd  rdx, eax
    mov     r9d, [rbx + rdx*4]
    movsxd  rdx, ecx
    mov     r10d, [rbx + rdx*4]
    cmp     r10d, r9d
    jle     .noc
    mov     r8d, ecx
.noc:
    movsxd  rdx, r14d
    mov     r9d, [rbx + rdx*4]
    movsxd  rdx, r8d
    mov     r10d, [rbx + rdx*4]
    cmp     r10d, r9d
    jle     .sret
    movsxd  rdx, r14d
    mov     ecx, [rbx + rdx*4]
    mov     [rbx + rdx*4], r10d
    movsxd  rdx, r8d
    mov     [rbx + rdx*4], ecx
    mov     r14d, r8d
    jmp     .sift
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
