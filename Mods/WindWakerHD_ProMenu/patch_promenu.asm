[WWHDProMenuUS]
moduleMatches = 0x475BD29F,0xa8745b2f
.origin = codecave
_pointer:
lis r9, 0x1020
lwz r9, -0x7CBC(r9)      # sIngameUi
cmpwi r9, 0
bne _off
lbz r9, 0x26c(r12)       # outside gameplay: game value
blr
_off:
li r9, 0
blr
_bagfix:              # open bag: if the cursor jumps to the tabs, put it back on an item
mflr r0
stwu r1, -0x10(r1)
stw r31, 0xc(r1)
stw r30, 8(r1)
stw r0, 0x14(r1)
mr r31, r3            # hdMenuMain_c
lis r12, 0x1020
lwz r12, -0x7c88(r12)
lbz r0, 0x14(r12)
cmpwi r0, 0           # stick navigation disabled
beq _bagfix_end
lis r30, 0x101F
lwz r30, 0x4ff0(r30)   # menu input manager
cmpwi r30, 0
beq _bagfix_end
lwz r3, 0x70(r30)     # focused receiver
cmpwi r3, 0           # nothing (item held): leave it alone
beq _bagfix_end
lwz r4, 0x10(r3)
mr r3, r31
lis r12, 0x0269
addi r12, r12, -0x1664   # child index of the receiver (0268E99C)
mtctr r12
bctrl
cmpwi r3, 0x2e        # outside this menu (ITEMS / MAP)
beq _bagfix_move
cmpwi r3, 0x11
beq _bagfix_move
cmpwi r3, 0x12
beq _bagfix_move
cmpwi r3, 0x13
beq _bagfix_move
cmpwi r3, 0x28
bne _bagfix_end
_bagfix_move:
lwz r5, 0x48(r31)     # child count
cmplwi r5, 0x1c
blt _bagfix_end
lwz r6, 0x4c(r31)     # child array
addi r6, r6, 0x50     # child 0x14 = first bag slot
li r7, 8
_bagfix_loop:
lwz r8, 0(r6)
cmpwi r8, 0
beq _bagfix_next
lbz r9, 0xfc(r8)      # slot filled?
cmpwi r9, 0
beq _bagfix_next
lwz r4, 0x50(r8)
cmpwi r4, 0
beq _bagfix_next
_bagfix_select:
mr r3, r30
lis r12, 0x0261
addi r12, r12, 0x5154   # select (02615154)
mtctr r12
bctrl
b _bagfix_end
_bagfix_next:
addi r6, r6, 4
addi r7, r7, -1
cmpwi r7, 0
bne _bagfix_loop
lwz r5, 0x48(r31)     # empty bag: go to Back (child 0x1C)
cmplwi r5, 0x1c
ble _bagfix_end
lwz r6, 0x4c(r31)
lwz r8, 0x70(r6)
cmpwi r8, 0
beq _bagfix_end
lwz r4, 0x50(r8)
cmpwi r4, 0
beq _bagfix_end
b _bagfix_select
_bagfix_end:
mr r3, r31
lis r12, 0x0269
addi r12, r12, -0x1520   # original call (0268EAE0)
mtctr r12
bctrl
lwz r0, 0x14(r1)
lwz r30, 8(r1)
lwz r31, 0xc(r1)
mtlr r0
addi r1, r1, 0x10
blr

# setMode(0): read buttons from the GamePad instead of a Pro Controller
0x026180C0 = nop
# "is a Pro Controller connected?" -> yes
0x02617FCC = li r3, 1
0x02617FD0 = blr
# allow gyro in Pro Controller mode
0x02618650 = nop
# ignore touch during gameplay, keep it on the title screen
0x02618F14 = bl _pointer
# keep the cursor in the bag (game bug after a trade)
0x0268FF64 = bl _bagfix

[WWHDProMenuEU]
moduleMatches = 0xB7E748DE
.origin = codecave
_pointer:
lis r9, 0x1020
lwz r9, -0x7CA4(r9)      # sIngameUi
cmpwi r9, 0
bne _off
lbz r9, 0x26c(r12)       # outside gameplay: game value
blr
_off:
li r9, 0
blr
_bagfix:              # open bag: if the cursor jumps to the tabs, put it back on an item
mflr r0
stwu r1, -0x10(r1)
stw r31, 0xc(r1)
stw r30, 8(r1)
stw r0, 0x14(r1)
mr r31, r3            # hdMenuMain_c
lis r12, 0x1020
lwz r12, -0x7c70(r12)
lbz r0, 0x14(r12)
cmpwi r0, 0           # stick navigation disabled
beq _bagfix_end
lis r30, 0x101F
lwz r30, 0x5008(r30)   # menu input manager
cmpwi r30, 0
beq _bagfix_end
lwz r3, 0x70(r30)     # focused receiver
cmpwi r3, 0           # nothing (item held): leave it alone
beq _bagfix_end
lwz r4, 0x10(r3)
mr r3, r31
lis r12, 0x0269
addi r12, r12, -0xf60   # child index of the receiver (0268F0A0)
mtctr r12
bctrl
cmpwi r3, 0x2e        # outside this menu (ITEMS / MAP)
beq _bagfix_move
cmpwi r3, 0x11
beq _bagfix_move
cmpwi r3, 0x12
beq _bagfix_move
cmpwi r3, 0x13
beq _bagfix_move
cmpwi r3, 0x28
bne _bagfix_end
_bagfix_move:
lwz r5, 0x48(r31)     # child count
cmplwi r5, 0x1c
blt _bagfix_end
lwz r6, 0x4c(r31)     # child array
addi r6, r6, 0x50     # child 0x14 = first bag slot
li r7, 8
_bagfix_loop:
lwz r8, 0(r6)
cmpwi r8, 0
beq _bagfix_next
lbz r9, 0xfc(r8)      # slot filled?
cmpwi r9, 0
beq _bagfix_next
lwz r4, 0x50(r8)
cmpwi r4, 0
beq _bagfix_next
_bagfix_select:
mr r3, r30
lis r12, 0x0261
addi r12, r12, 0x5858   # select (02615858)
mtctr r12
bctrl
b _bagfix_end
_bagfix_next:
addi r6, r6, 4
addi r7, r7, -1
cmpwi r7, 0
bne _bagfix_loop
lwz r5, 0x48(r31)     # empty bag: go to Back (child 0x1C)
cmplwi r5, 0x1c
ble _bagfix_end
lwz r6, 0x4c(r31)
lwz r8, 0x70(r6)
cmpwi r8, 0
beq _bagfix_end
lwz r4, 0x50(r8)
cmpwi r4, 0
beq _bagfix_end
b _bagfix_select
_bagfix_end:
mr r3, r31
lis r12, 0x0269
addi r12, r12, -0xe1c   # original call (0268F1E4)
mtctr r12
bctrl
lwz r0, 0x14(r1)
lwz r30, 8(r1)
lwz r31, 0xc(r1)
mtlr r0
addi r1, r1, 0x10
blr

# setMode(0): read buttons from the GamePad instead of a Pro Controller
0x026187C4 = nop
# "is a Pro Controller connected?" -> yes
0x026186D0 = li r3, 1
0x026186D4 = blr
# allow gyro in Pro Controller mode
0x02618D54 = nop
# ignore touch during gameplay, keep it on the title screen
0x02619618 = bl _pointer
# keep the cursor in the bag (game bug after a trade)
0x02690668 = bl _bagfix

[WWHDProMenuJP]
moduleMatches = 0x74BD3F6A
.origin = codecave
_pointer:
lis r9, 0x1020
lwz r9, -0x7C74(r9)      # sIngameUi
cmpwi r9, 0
bne _off
lbz r9, 0x26c(r12)       # outside gameplay: game value
blr
_off:
li r9, 0
blr
_bagfix:              # open bag: if the cursor jumps to the tabs, put it back on an item
mflr r0
stwu r1, -0x10(r1)
stw r31, 0xc(r1)
stw r30, 8(r1)
stw r0, 0x14(r1)
mr r31, r3            # hdMenuMain_c
lis r12, 0x1020
lwz r12, -0x7c40(r12)
lbz r0, 0x14(r12)
cmpwi r0, 0           # stick navigation disabled
beq _bagfix_end
lis r30, 0x101F
lwz r30, 0x5038(r30)   # menu input manager
cmpwi r30, 0
beq _bagfix_end
lwz r3, 0x70(r30)     # focused receiver
cmpwi r3, 0           # nothing (item held): leave it alone
beq _bagfix_end
lwz r4, 0x10(r3)
mr r3, r31
lis r12, 0x0269
addi r12, r12, -0xae8   # child index of the receiver (0268F518)
mtctr r12
bctrl
cmpwi r3, 0x2e        # outside this menu (ITEMS / MAP)
beq _bagfix_move
cmpwi r3, 0x11
beq _bagfix_move
cmpwi r3, 0x12
beq _bagfix_move
cmpwi r3, 0x13
beq _bagfix_move
cmpwi r3, 0x28
bne _bagfix_end
_bagfix_move:
lwz r5, 0x48(r31)     # child count
cmplwi r5, 0x1c
blt _bagfix_end
lwz r6, 0x4c(r31)     # child array
addi r6, r6, 0x50     # child 0x14 = first bag slot
li r7, 8
_bagfix_loop:
lwz r8, 0(r6)
cmpwi r8, 0
beq _bagfix_next
lbz r9, 0xfc(r8)      # slot filled?
cmpwi r9, 0
beq _bagfix_next
lwz r4, 0x50(r8)
cmpwi r4, 0
beq _bagfix_next
_bagfix_select:
mr r3, r30
lis r12, 0x0261
addi r12, r12, 0x5d2c   # select (02615D2C)
mtctr r12
bctrl
b _bagfix_end
_bagfix_next:
addi r6, r6, 4
addi r7, r7, -1
cmpwi r7, 0
bne _bagfix_loop
lwz r5, 0x48(r31)     # empty bag: go to Back (child 0x1C)
cmplwi r5, 0x1c
ble _bagfix_end
lwz r6, 0x4c(r31)
lwz r8, 0x70(r6)
cmpwi r8, 0
beq _bagfix_end
lwz r4, 0x50(r8)
cmpwi r4, 0
beq _bagfix_end
b _bagfix_select
_bagfix_end:
mr r3, r31
lis r12, 0x0269
addi r12, r12, -0x9a4   # original call (0268F65C)
mtctr r12
bctrl
lwz r0, 0x14(r1)
lwz r30, 8(r1)
lwz r31, 0xc(r1)
mtlr r0
addi r1, r1, 0x10
blr

# setMode(0): read buttons from the GamePad instead of a Pro Controller
0x02618C98 = nop
# "is a Pro Controller connected?" -> yes
0x02618BA4 = li r3, 1
0x02618BA8 = blr
# allow gyro in Pro Controller mode
0x02619228 = nop
# ignore touch during gameplay, keep it on the title screen
0x02619AEC = bl _pointer
# keep the cursor in the bag (game bug after a trade)
0x02690AE0 = bl _bagfix