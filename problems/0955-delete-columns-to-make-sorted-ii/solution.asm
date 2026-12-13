; LeetCode 955. Delete Columns to Make Sorted II
default rel
section .text
global minDeletionSize

; int minDeletionSize(char **strs, int strsSize)
; sorted[i] 表示第 i 行在已保留列上已严格大于第 i-1 行。逐列判断：若存在还未严格有序
; 的相邻行在该列降序，则整列必须删除；否则保留该列并更新 sorted 标记。
minDeletionSize:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 112              ; 100 字节 sorted 标记
    mov r12, rdi
    mov r13d, esi
    xor eax, eax
    cmp r13d, 1
    jle .done
    xor ecx, ecx
.zs:
    cmp ecx, r13d
    jge .zs_done
    mov byte [rsp + rcx], 0
    inc ecx
    jmp .zs
.zs_done:
    movzx r14d, byte [r12]     ; 第 0 行指针
    ; 列数
    xor ebx, ebx
.cl:
    mov rax, [r12]
    movzx edx, byte [rax + rbx]
    test dl, dl
    jz .cl_done
    ; 检查该列是否必须删除
    mov ecx, 1
.chk:
    cmp ecx, r13d
    jge .keep
    cmp byte [rsp + rcx], 0
    jne .chk_next
    mov rax, [r12 + rcx*8]
    movzx r8d, byte [rax + rbx]
    mov r9, [r12 + rcx*8 - 8]
    movzx r10d, byte [r9 + rbx]
    cmp r8d, r10d
    jl .del
.chk_next:
    inc ecx
    jmp .chk
.del:
    inc r15d
    inc rbx
    jmp .cl
.keep:
    mov ecx, 1
.upd:
    cmp ecx, r13d
    jge .upd_done
    cmp byte [rsp + rcx], 0
    jne .upd_next
    mov rax, [r12 + rcx*8]
    movzx r8d, byte [rax + rbx]
    mov r9, [r12 + rcx*8 - 8]
    movzx r10d, byte [r9 + rbx]
    cmp r8d, r10d
    jle .upd_next
    mov byte [rsp + rcx], 1
.upd_next:
    inc ecx
    jmp .upd
.upd_done:
    inc rbx
    jmp .cl
.cl_done:
    mov eax, r15d
.done:
    add rsp, 112
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits