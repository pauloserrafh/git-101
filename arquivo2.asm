section .data
    msg db "Hello, World!", 0xa  ; 0xa is a newline character
    msglen equ $ - msg           ; Calculate length of message

section .text
    global _start

_start:
    ; sys_write(stdout, msg, msglen)
    mov rax, 1         ; syscall number for write
    mov rdi, 1         ; file descriptor 1 is stdout
    mov rsi, msg       ; pointer to the message
    mov rdx, msglen    ; message length
    syscall            ; call kernel

    ; sys_exit(0)
    mov rax, 60        ; syscall number for exit
    mov rdi, 0         ; return 0 (no error)
    syscall            ; call kernel
