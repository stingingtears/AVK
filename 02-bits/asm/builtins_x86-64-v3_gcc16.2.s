"bi_popcount32":
        xor     eax, eax
        popcnt  eax, edi
        ret
"bi_parity32":
        xor     eax, eax
        popcnt  eax, edi
        and     eax, 1
        ret
"bi_clz32":
        xor     eax, eax
        lzcnt   eax, edi
        ret
"bi_ctz32":
        xor     eax, eax
        tzcnt   eax, edi
        ret
"bi_bswap32":
        mov     eax, edi
        bswap   eax
        ret
"bi_clzll":
        xor     eax, eax
        lzcnt   rax, rdi
        ret
