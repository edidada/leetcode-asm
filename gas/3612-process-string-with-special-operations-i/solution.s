# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3612. Process String with Special Operations I
    # char *processStr(char *s)
    # 直接模拟：字母追加，'*' 删除末尾，'#' 复制当前串，'%' 反转当前串。
    #
    # System V AMD64 ABI: rdi = s
    .bss
    .balign 1
process_str_buffer:
    .zero 1048576 * 1
    .text
    .globl processStr
processStr:
    leaq process_str_buffer(%rip), %r8
    xorl %r9d, %r9d  # current length
    xorl %ecx, %ecx  # input index
.LprocessStrloop:
    movzbl (%rdi,%rcx,1), %eax
    testb %al, %al
    jz .LprocessStrdone
    cmpb $42, %al
    je .LprocessStrstar
    cmpb $35, %al
    je .LprocessStrhash
    cmpb $37, %al
    je .LprocessStrpercent
    movb %al, (%r8,%r9,1)  # ordinary letter
    incl %r9d
    jmp .LprocessStrnext
.LprocessStrstar:
    testl %r9d, %r9d
    jz .LprocessStrnext
    decl %r9d
    jmp .LprocessStrnext
.LprocessStrhash:
    xorl %edx, %edx
.LprocessStrhash_copy:
    cmpl %r9d, %edx
    jge .LprocessStrhash_done
    movb (%r8,%rdx,1), %al
    movl %r9d, %r10d
    addl %edx, %r10d
    movb %al, (%r8,%r10,1)
    incl %edx
    jmp .LprocessStrhash_copy
.LprocessStrhash_done:
    addl %r9d, %r9d
    jmp .LprocessStrnext
.LprocessStrpercent:
    xorl %edx, %edx
    movl %r9d, %r10d
    decl %r10d
.LprocessStrreverse_loop:
    cmpl %r10d, %edx
    jge .LprocessStrnext
    movb (%r8,%rdx,1), %al
    movb (%r8,%r10,1), %r11b
    movb %r11b, (%r8,%rdx,1)
    movb %al, (%r8,%r10,1)
    incl %edx
    decl %r10d
    jmp .LprocessStrreverse_loop
.LprocessStrnext:
    incl %ecx
    jmp .LprocessStrloop
.LprocessStrdone:
    movb $0, (%r8,%r9,1)
    leaq process_str_buffer(%rip), %rax
    ret
    .section .note.GNU-stack,"",@progbits

