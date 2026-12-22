bswap32:
        srli    a1, a0, 8
        lui     a2, 16
        srliw   a3, a0, 24
        addi    a2, a2, -256
        and     a1, a1, a2
        and     a2, a2, a0
        or      a1, a1, a3
        slli    a2, a2, 8
        slliw   a0, a0, 24
        or      a0, a0, a2
        or      a0, a0, a1
        ret

is_pow2:
        addi    a1, a0, -1
        xor     a0, a0, a1
        sltu    a0, a1, a0
        ret

parity32:
        srliw   a1, a0, 16
        xor     a0, a0, a1
        srliw   a1, a0, 8
        xor     a0, a0, a1
        srli    a1, a0, 4
        xor     a0, a0, a1
        lui     a1, 7
        andi    a0, a0, 15
        addi    a1, a1, -1642
        srlw    a0, a1, a0
        andi    a0, a0, 1
        ret

popcount32:
        srli    a1, a0, 1
        lui     a2, 349525
        addi    a2, a2, 1365
        and     a1, a1, a2
        lui     a2, 209715
        addi    a2, a2, 819
        sub     a0, a0, a1
        and     a1, a0, a2
        srli    a0, a0, 2
        and     a0, a0, a2
        lui     a2, 61681
        add     a0, a0, a1
        srli    a1, a0, 4
        add     a0, a0, a1
        lui     a1, 4112
        addi    a2, a2, -241
        and     a0, a0, a2
        addi    a1, a1, 257
        mul     a0, a0, a1
        srliw   a0, a0, 24
        ret

.LCPI4_0:
        .ascii  "\000\001\034\002\035\016\030\003\036\026\024\017\031\021\004\b\037\033\r\027\025\023\020\007\032\f\022\006\013\005\n\t"
ctz32:
        neg     a1, a0
        lui     a2, 30667
        and     a1, a1, a0
        addi    a2, a2, 1329
        mul     a1, a1, a2
.Lpcrel_hi0:
        auipc   a2, %pcrel_hi(.LCPI4_0)
        srliw   a1, a1, 27
        addi    a2, a2, %pcrel_lo(.Lpcrel_hi0)
        add     a1, a1, a2
        lbu     a1, 0(a1)
        seqz    a0, a0
        addi    a0, a0, -1
        and     a0, a0, a1
        andi    a0, a0, 31
        ret

clz32:
        srliw   a1, a0, 16
        seqz    a1, a1
        slli    a1, a1, 4
        sllw    a0, a0, a1
        srliw   a2, a0, 24
        seqz    a2, a2
        slli    a2, a2, 3
        sllw    a0, a0, a2
        or      a1, a1, a2
        srliw   a2, a0, 28
        seqz    a2, a2
        slli    a2, a2, 2
        sllw    a0, a0, a2
        or      a1, a1, a2
        srliw   a2, a0, 30
        seqz    a2, a2
        slli    a2, a2, 1
        sllw    a0, a0, a2
        not     a0, a0
        srliw   a0, a0, 31
        or      a1, a1, a2
        or      a0, a0, a1
        ret

next_pow2:
        snez    a1, a0
        sub     a0, a0, a1
        srli    a1, a0, 1
        or      a0, a0, a1
        srli    a1, a0, 2
        or      a0, a0, a1
        srli    a1, a0, 4
        or      a0, a0, a1
        srli    a1, a0, 8
        or      a0, a0, a1
        srli    a1, a0, 16
        or      a0, a0, a1
        srli    a1, a0, 32
        or      a0, a0, a1
        addi    a0, a0, 1
        ret

sign_extend:
        neg     a1, a1
        sll     a0, a0, a1
        sra     a0, a0, a1
        ret

sat_add32:
        mv      a2, a0
        addw    a0, a0, a1
        add     a1, a1, a2
        beq     a0, a1, .LBB8_2
        sraiw   a0, a1, 31
        lui     a1, 524288
        xor     a0, a0, a1
.LBB8_2:
        ret

is_pow2_branchy:
        beqz    a0, .LBB9_6
        li      a1, 1
        beq     a0, a1, .LBB9_7
        li      a1, 3
.LBB9_3:
        mv      a2, a0
        andi    a0, a0, 1
        bnez    a0, .LBB9_6
        srli    a0, a2, 1
        bgeu    a2, a1, .LBB9_3
        li      a0, 1
        ret
.LBB9_6:
        li      a1, 0
.LBB9_7:
        mv      a0, a1
        ret

sat_add32_branchy:
        mv      a2, a0
        addw    a0, a0, a1
        add     a1, a1, a2
        beq     a0, a1, .LBB10_2
        sraiw   a0, a1, 31
        lui     a1, 524288
        xor     a0, a0, a1
.LBB10_2:
        ret

