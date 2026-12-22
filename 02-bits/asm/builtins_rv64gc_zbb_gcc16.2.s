bi_popcount32:
        cpopw   a0,a0
        ret
bi_parity32:
        cpopw   a0,a0
        andi    a0,a0,1
        ret
bi_clz32:
        clzw    a0,a0
        ret
bi_ctz32:
        ctzw    a0,a0
        ret
bi_bswap32:
        rev8    a0,a0
        srai    a0,a0,32
        ret
bi_clzll:
        clz     a0,a0
        ret
