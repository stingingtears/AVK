"bi_popcount32":
        sub     rsp, 8
        mov     edi, edi
        call    "__popcountdi2"
        add     rsp, 8
        ret
"bi_parity32":
        mov     eax, edi
        shr     eax, 16
        xor     eax, edi
        xor     al, ah
        setnp   al
        movzx   eax, al
        ret
"bi_clz32":
        bsr     eax, edi
        xor     eax, 31
        ret
"bi_ctz32":
        xor     eax, eax
        rep bsf eax, edi
        ret
"bi_bswap32":
        mov     eax, edi
        bswap   eax
        ret
"bi_clzll":
        bsr     rax, rdi
        xor     eax, 63
        ret
