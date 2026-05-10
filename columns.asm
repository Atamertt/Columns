################# CSC258 Assembly Final Project ###################
# This file contains our implementation of Columns.
#
# Student 1: Salih Atamert Cam 1010499097
# Student 2: Borodaenko Sofia 1010973029
#
# We assert that the code submitted heaare is entirely our own 
# creation, and will indicate otherwise when it is not.
#
######################## Bitmap Display Configuration ########################
# - Unit width in pixels:       32
# - Unit height in pixels:      32
# - Display width in pixels:    1
# - Display height in pixels:   1
# - Base Address for Display:   0x10008000 ($gp)
##############################################################################

    .data
##############################################################################
# Immutable Data
##############################################################################
# The address of the bitmap display. Don't forget to connect it!
ADDR_DSPL:
    .word 0x10008000
# The address of the keyboard. Don't forget to connect it!
ADDR_KBRD:
    .word 0xffff0000

##############################################################################
# Mutable Data
##############################################################################
column_addr:
    .word 0

color_top:
    .word 0xff0000            # red
color_mid:
    .word 0x00ff00            # green
color_bot:
    .word 0x0000ff            # blue

colors:
    .word 0xff0000, 0x00ff00, 0x0000ff, 0xffd301, 0xff1dcf, 0x00ffff
    
column_colors: .word 0xffffff, 0xffffff, 0xffffff     # top, middle, bottom FOR MAIN COLOUR
preview_colours: .word 0x0000ff, 0xffd301, 0xff1dcf     # top, middle, bottom FOR FIRST PREV
preview_colours2: .word 0x00ff00, 0xff0000, 0x0000ff    # top, middle, bottom FOR SECOND PREV
preview_colours3: .word 0x00ff00, 0x00ff00, 0x00ffff     # top, middle, bottom FOR THIRD PREV
preview_colours4: .word 0xff1dcf, 0xff1dcf, 0xff1dcf     # top, middle, bottom FOR FOURTH PREV

bg_color:
    .word 0x000000            # black
border_color:
    .word 0x808080            # gray

gravity_counter:
    .word 0
gravity_speed:
    .word 0             # as the value gets larger, the column falls slower
    
grid: .space 1368   # INNER BACKEND GRID 6 * 19 * 4 * 3 6 rows 19 columns and each contains enough space for a word and we multiply with 3 because
                    # We are adding max 3 pixels when iterating through gameboard.
delete_count: .word 0   

saved_color: .word 0x000000, 0x000000, 0x000000 # top, middle, bottom for the saved colour
is_it_saved: .word 0
##############################################################################
# Code
##############################################################################
	.text
	.globl main

    # Run the game.
main:
    # Initialize the game
    lw $t0, ADDR_DSPL
    lw $t7, bg_color

    # Clear whole board
    li $t2, 0
    li $t3, 16384
    
     clear_board_beginning:                 # first making every pixel black, this is required for restart mechanic
      add $t4, $t0, $t2                     # storing the address of the pixel in t4
      sw $t7, 0($t4)                        # coloring the pixel bg_color
      addi $t2, $t2, 4                      # moving to the next pixel
      ble $t2, $t3, clear_board_beginning   # clearing until we reach end
    
    # Writing PRESS E H M
      ################
      # P
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 280
      li $t7, 0xFFFFFF
      
      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)
  
      sw $t7, 0($t0)
      sw $t7, 128($t0)
      sw $t7, 256($t0)
      sw $t7, 384($t0)
      sw $t7, 512($t0)
      
      sw $t7, 8($t0)
      sw $t7, 136($t0)
      
      sw $t7, 256($t0)
      sw $t7, 260($t0)
      sw $t7, 264($t0)

      lw $t0, ADDR_DSPL
      addi $t0, $t0, 296
      
      ################
      # R
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 296
      
      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)

      sw $t7, 128($t0)
      sw $t7, 256($t0)
      sw $t7, 384($t0)
      sw $t7, 512($t0)

      sw $t7, 136($t0)

      sw $t7, 260($t0)
      sw $t7, 264($t0)

      sw $t7, 388($t0)
      sw $t7, 520($t0)

      ################
      # E
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 312
      
      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)
      
      sw $t7, 128($t0)
      sw $t7, 256($t0)
      sw $t7, 384($t0)
      sw $t7, 512($t0)
      
      sw $t7, 260($t0)
      sw $t7, 264($t0)
      
      sw $t7, 516($t0)
      sw $t7, 520($t0)

      ################
      # S
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 328

      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)

      sw $t7, 128($t0)

      sw $t7, 256($t0)
      sw $t7, 260($t0)
      sw $t7, 264($t0)

      sw $t7, 392($t0)

      sw $t7, 512($t0)
      sw $t7, 516($t0)
      sw $t7, 520($t0)

      ################
      # S
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 344

      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)

      sw $t7, 128($t0)

      sw $t7, 256($t0)
      sw $t7, 260($t0)
      sw $t7, 264($t0)

      sw $t7, 392($t0)

      sw $t7, 512($t0)
      sw $t7, 516($t0)
      sw $t7, 520($t0)

      ################
      # E
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 1560
      
      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)

      sw $t7, 128($t0)
      sw $t7, 256($t0)
      sw $t7, 384($t0)
      sw $t7, 512($t0)

      sw $t7, 260($t0)
      sw $t7, 264($t0)

      sw $t7, 516($t0)
      sw $t7, 520($t0)

      ################
      # H
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 1588
      
      sw $t7, 0($t0)
      sw $t7, 128($t0)
      sw $t7, 256($t0)
      sw $t7, 384($t0)
      sw $t7, 512($t0)

      sw $t7, 8($t0)
      sw $t7, 136($t0)
      sw $t7, 264($t0)
      sw $t7, 392($t0)
      sw $t7, 520($t0)

      sw $t7, 260($t0)


      ################
      # M
      ################h
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 1616
      
      sw $t7, 0($t0)
      sw $t7, 16($t0)

      sw $t7, 128($t0)
      sw $t7, 132($t0)
      sw $t7, 140($t0)
      sw $t7, 144($t0)

      sw $t7, 256($t0)
      sw $t7, 264($t0)
      sw $t7, 272($t0)

      sw $t7, 384($t0)
      sw $t7, 400($t0)

      sw $t7, 512($t0)
      sw $t7, 528($t0)
      
    jal choose_difficulty

    # Clear PRESS E H M
      ################
      # P
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 280
      li $t7, 0x000000
      
      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)
  
      sw $t7, 0($t0)
      sw $t7, 128($t0)
      sw $t7, 256($t0)
      sw $t7, 384($t0)
      sw $t7, 512($t0)
      
      sw $t7, 8($t0)
      sw $t7, 136($t0)
      
      sw $t7, 256($t0)
      sw $t7, 260($t0)
      sw $t7, 264($t0)

      lw $t0, ADDR_DSPL
      addi $t0, $t0, 296
      
      ################
      # R
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 296
      
      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)

      sw $t7, 128($t0)
      sw $t7, 256($t0)
      sw $t7, 384($t0)
      sw $t7, 512($t0)

      sw $t7, 136($t0)

      sw $t7, 260($t0)
      sw $t7, 264($t0)

      sw $t7, 388($t0)
      sw $t7, 520($t0)

      ################
      # E
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 312
      
      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)

      sw $t7, 128($t0)
      sw $t7, 256($t0)
      sw $t7, 384($t0)
      sw $t7, 512($t0)
      
      sw $t7, 260($t0)
      sw $t7, 264($t0)
      
      sw $t7, 516($t0)
      sw $t7, 520($t0)


      ################
      # S
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 328

      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)

      sw $t7, 128($t0)

      sw $t7, 256($t0)
      sw $t7, 260($t0)
      sw $t7, 264($t0)

      sw $t7, 392($t0)

      sw $t7, 512($t0)
      sw $t7, 516($t0)
      sw $t7, 520($t0)


      ################
      # S
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 344

      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)

      sw $t7, 128($t0)

      sw $t7, 256($t0)
      sw $t7, 260($t0)
      sw $t7, 264($t0)

      sw $t7, 392($t0)

      sw $t7, 512($t0)
      sw $t7, 516($t0)
      sw $t7, 520($t0)

      ################
      # E
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 1560
      
      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)

      sw $t7, 128($t0)
      sw $t7, 256($t0)
      sw $t7, 384($t0)
      sw $t7, 512($t0)

      sw $t7, 260($t0)
      sw $t7, 264($t0)

      sw $t7, 516($t0)
      sw $t7, 520($t0)

      ################
      # H
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 1588
      
      sw $t7, 0($t0)
      sw $t7, 128($t0)
      sw $t7, 256($t0)
      sw $t7, 384($t0)
      sw $t7, 512($t0)

      sw $t7, 8($t0)
      sw $t7, 136($t0)
      sw $t7, 264($t0)
      sw $t7, 392($t0)
      sw $t7, 520($t0)

      sw $t7, 260($t0)

      ################
      # M
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 1616

      sw $t7, 0($t0)
      sw $t7, 16($t0)

      sw $t7, 128($t0)
      sw $t7, 132($t0)
      sw $t7, 140($t0)
      sw $t7, 144($t0)

      sw $t7, 256($t0)
      sw $t7, 264($t0)
      sw $t7, 272($t0)

      sw $t7, 384($t0)
      sw $t7, 400($t0)

      sw $t7, 512($t0)
      sw $t7, 528($t0)
    
    
    lw $t5, border_color       # $t5 = gray (for borders)

    li $t4, 0                  # Loop variable
    lw $t0, ADDR_DSPL
    addi $t0, $t0, 400
    
    
    top_bottom_loop:
        sw $t5, 0($t0)                # top border
        sw $t5, 2560($t0)             # bottom border
        addi $t4, $t4, 1
        addi $t0, $t0, 4
        ble $t4, 7, top_bottom_loop

    
    li $t4, 0
    lw $t0, ADDR_DSPL
    addi $t0, $t0, 400
    
    left_right_loop:
        sw $t5, 0($t0)                # left border
        sw $t5, 28($t0)               # right border
        addi $t4, $t4, 1
        addi $t0, $t0, 128
        ble $t4, 19, left_right_loop

    
    lw $t0, ADDR_DSPL
    addi $t0, $t0, 400            # top-left border
    addi $t0, $t0, 140            # inside: 128 down, 12 right
    sw $t0, column_addr
        
    jal spawn_new_column
    
    # reset the saved colour
    la $t3 saved_color
    lw $t6, bg_color
    sw $t6, 0($t3)
    sw $t6, 4($t3)
    sw $t6, 8($t3)
    
    li $t1, 0   # nothing saved
    sw $t1, is_it_saved

game_loop:
    # 1a. Check if key has been pressed
    # 1b. Check which key has been pressed
    # 2a. Check for collisions
	# 2b. Update locations (capdwsules)
	# 3. Draw the screen
	# 4. Sleep

    # 5. Go back to Step 1
    
    lw $t8, ADDR_KBRD
    lw $t9, 0($t8)
    beq $t9, 1, key_pressed   # checking if any key has been pressed

    # small sleep
    li $v0, 32
    li $a0, 20
    syscall
    
    jal draw_preview_column # draw the preview columns on the side

    lw $t0, gravity_counter # until gravity counter reaches gravity speed, we don't apply gravity
    addi $t0, $t0, 1
    sw $t0, gravity_counter

    lw $t1, gravity_speed
    blt $t0, $t1, game_loop

    li $t0, 0
    sw $t0, gravity_counter
    
    jal gravity_step
    j game_loop

choose_difficulty:
    
    lw $t8, ADDR_KBRD
    lw $t9, 0($t8)
    beq $t9, $zero, choose_difficulty   # checking if any key has been pressed

    lw $a0, 4($t8)
    
    li $t1 0x65 # 'e' easy
    beq $a0, $t1, set_easy
    
    li $t1 0x68 # 'h' hard
    beq $a0, $t1, set_hard
    
    li $t1 0x6D # 'm' medium
    beq $a0, $t1, set_medium

    j choose_difficulty                 # staying inside the function until a difficulty selected
    
set_medium:
  lw $t1, gravity_speed
  li $t1, 30
  sw $t1, gravity_speed
  
  jr $ra
  
set_easy:
  lw $t1, gravity_speed
  li $t1, 40
  sw $t1, gravity_speed

  jr $ra
  
set_hard:
  lw $t1, gravity_speed
  li $t1, 20
  sw $t1, gravity_speed

  jr $ra
  
key_pressed:
  lw $a0, 4($t8)

  li $t1, 0x61 
  beq $a0, $t1, move_left        # 'a'

  li $t1, 0x73
  beq $a0, $t1, move_down        # 's'

  li $t1, 0x64
  beq $a0, $t1, move_right       # 'd'

  li $t1, 0x77
  beq $a0, $t1, rotate_column    # 'w'

  li $t1 0x70
  beq $a0, $t1, pause_game        # 'p'

  li $t1 0x71
  beq $a0, $t1, quit_game         # 'q'
  
  li $t1 0x66                     
  beq $a0, $t1, save_colour       # 'f'

  j game_loop

quit_game:
    li $v0, 10                   # Quit gracefully
	syscall

pause_game:

    lw $t0, ADDR_DSPL
    addi $t0, $t0, 236
    li $t7, 0xFFFFFF
    
    sw $t7, 0($t0)                 # drawing "P" 
    sw $t7, 4($t0)
    sw $t7, 8($t0)

    sw $t7, 0($t0)
    sw $t7, 128($t0)
    sw $t7, 256($t0)
    sw $t7, 384($t0)
    sw $t7, 512($t0)
    
    sw $t7, 8($t0)
    sw $t7, 136($t0)
    
    sw $t7, 256($t0)
    sw $t7, 260($t0)
    sw $t7, 264($t0)
    
    lw $t8, ADDR_KBRD
    lw $t9, 0($t8)
    beq $t9, $zero, pause_game     # no key pressed

    lw $a0, 4($t8)
    li $t1, 0x71                   # 'q'
    beq $a0, $t1, quit_game
    
    lw $a0, 4($t8)
    li $t1, 0x70                   # 'p'
    bne $a0, $t1, pause_game       # if p hasn't been pressed yet, we go back to the start of pause_game, if pressed we continue

    lw $t0, ADDR_DSPL
    lw $t7, bg_color
    addi $t0, $t0, 236
    
    sw $t7, 0($t0)                 # deleting "P" 
    sw $t7, 4($t0)
    sw $t7, 8($t0)
    
    sw $t7, 0($t0)
    sw $t7, 128($t0)
    sw $t7, 256($t0)
    sw $t7, 384($t0)
    sw $t7, 512($t0)
    
    sw $t7, 8($t0)
    sw $t7, 136($t0)
    
    sw $t7, 256($t0)
    sw $t7, 260($t0)
    sw $t7, 264($t0)
    
    jr $ra

draw_column:                      # drawing the 3x1 column
  lw $t0, column_addr
  lw $t1, color_top
  lw $t2, color_mid
  lw $t3, color_bot
  
  sw $t1, 0($t0)
  sw $t2, 128($t0)
  sw $t3, 256($t0)

  jr $ra

erase_column:                      # deleting the 3x1 column
  lw $t0, column_addr
  lw $t1, bg_color

  sw $t1, 0($t0)
  sw $t1, 128($t0)
  sw $t1, 256($t0)

  jr $ra

##############################################################################
# Left
##############################################################################
  move_left:
      addi $sp, $sp, -4
      sw $ra, 0($sp)
  
      jal can_move_left                   # checking if we can move left, v0 is the return value of can_move_left
      bne $v0, $zero, move_left_done      # if v0 is 1 it means we can not move so we terminate moving left, if v0 is 0 we continue
  
      jal erase_column
      lw $t0, column_addr
      addi $t0, $t0, -4
      sw $t0, column_addr
      jal draw_column
      j move_left_done
  
  can_move_left:
      lw $t0, column_addr
      lw $t7, border_color
      lw $t6, bg_color
  
      lw $t1, -4($t0)               # left of top
      beq $t1, $t7, blocked_left
      bne $t1, $t6, blocked_left
  
      lw $t1, 124($t0)              # left of middle
      beq $t1, $t7, blocked_left
      bne $t1, $t6, blocked_left
  
      lw $t1, 252($t0)              # left of bottom
      beq $t1, $t7, blocked_left
      bne $t1, $t6, blocked_left
  
      li $v0, 0                     # we can move left
      jr $ra
      
  blocked_left:                     # setting v0 1 indicating we are blocked
      li $v0, 1
      jr $ra
  
  move_left_done:                   # move left is over, we go back to where move left called
      lw $ra, 0($sp)
      addi $sp, $sp, 4
      jr $ra

##############################################################################
# Down
##############################################################################
  move_down:
      addi $sp, $sp, -4
      sw $ra, 0($sp)
  
      jal can_move_down                   # checking if we can move down, v0 is the return value of can_move_down
      bne $v0, $zero, lock_and_spawn      # if v0 is 1 it means we can not move so we go the lock_and_spawn function, if v0 is 0 we continue
  
      jal erase_column
      lw $t0, column_addr
      addi $t0, $t0, 128
      sw $t0, column_addr
      jal draw_column
      j move_down_done
      
  can_move_down:
      lw $t0, column_addr
      lw $t7, border_color
      lw $t6, bg_color
  
      lw $t1, 384($t0)              # cell below bottom block
  
      beq $t1, $t7, blocked_down    # bottom border
      bne $t1, $t6, blocked_down    # old settled block (not black)
  
      li $v0, 0                     # we can move down
      jr $ra
      
  blocked_down:
      li $v0, 1                     # setting v0 1 indicating we are blocked
      jr $ra
  
  move_down_done:                   # move down is over, we go back to where move down called
      lw $ra, 0($sp)
      addi $sp, $sp, 4
      jr $ra
    
##############################################################################
# Right
##############################################################################
  move_right:
      addi $sp, $sp, -4
      sw $ra, 0($sp)
  
      jal can_move_right                   # checking if we can move right, v0 is the return value of can_move_right
      bne $v0, $zero, move_right_done      # if v0 is 1 it means we can not move so we terminate moving right, if v0 is 0 we continue
  
      jal erase_column
      lw $t0, column_addr
      addi $t0, $t0, 4
      sw $t0, column_addr
      jal draw_column
      j move_right_done
      
  can_move_right:
      lw $t0, column_addr
      lw $t7, border_color
      lw $t6, bg_color
  
      lw $t1, 4($t0)                   # right of top
      beq $t1, $t7, blocked_right
      bne $t1, $t6, blocked_right
  
      lw $t1, 132($t0)                 # right of middle
      beq $t1, $t7, blocked_right
      bne $t1, $t6, blocked_right
  
      lw $t1, 260($t0)                 # right of bottom
      beq $t1, $t7, blocked_right
      bne $t1, $t6, blocked_right
  
      li $v0, 0                        # we can move right
      jr $ra
      
  blocked_right:
      li $v0, 1                       # setting v0 1 indicating we are blocked
      jr $ra
  
  move_right_done:                   # move right is over, we go back to where move left called
      lw $ra, 0($sp)
      addi $sp, $sp, 4
      jr $ra

##############################################################################
# Rotate
##############################################################################
  rotate_column:
      addi $sp, $sp, -4
      sw $ra, 0($sp)
  
      lw $t1, color_top           # saving top pixel in t1
      lw $t2, color_mid           # saving middle pixel in t2
      lw $t3, color_bot           # saving bottom pixel in t3
  
      sw $t1, color_bot           # initializing the bottom pixel color as top pixel's color
      sw $t2, color_top           # initializing the top pixel color as middle pixel's color
      sw $t3, color_mid           # initializing the middle pixel color as bottom pixel's color
  
      jal draw_column             # drawing the new column with the new pixel colors
      
      lw $ra, 0($sp)
      addi $sp, $sp, 4
  
      jr $ra

spawn_new_column:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
  
    lw $t0, ADDR_DSPL               # setting up new columns address
    addi $t0, $t0, 400
    addi $t0, $t0, 140
    sw $t0, column_addr
    
    jal get_col_from_prev           # SHIFT the colours
    jal randomize_colors            # RANDOMIZE the last prev column
    jal draw_column                 # DRAW the column

    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra

gravity_step:
    addi $sp, $sp, -4
    sw $ra, 0($sp)

    jal can_move_down                 # checking if the column can move down
    bne $v0, $zero, lock_and_spawn    # if we can not move further down, we go the function lock_and_spawn function

    jal erase_column                  # erasing the column from the current address
    lw $t0, column_addr
    addi $t0, $t0, 128
    sw $t0, column_addr
    jal draw_column                   # drawing the column in the new address
    j gravity_done                    # gravity step has been completed

gravity_done:
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra
  
lock_and_spawn:
    lw $t0, column_addr           # Loads the adress of the placed column
    lw $t1, -128($t0)             # Loads the color of the pixel above the top of the column
    lw $t2, border_color          # Loads the border color
    beq $t1, $t2, end_screen      # Ends the game if upper border has been reached
    
    addi $sp, $sp, -4
    sw $ra, 0($sp)                # save return address

   chain_matching:
      jal check_matching                # we check for the matchings
      jal delete_marked                 # performing deletion on the matched and marked pixels
      jal apply_gravity                 # moving every pixel down as much as we can after some pixels have been deleted
      lw $t3, delete_count              # geting how many still needed to be deleted
      bne $t3, $zero, chain_matching    # if there is still pixels we need to delete after the operations, we repeat the process again
    
    lw $a0, column_addr

    jal get_col_from_prev          # SHIFT preview queue
    
    jal randomize_colors           # RANDOMIZE the last preview column
    
    # RESET column_addr to spawn position
    lw $t0, ADDR_DSPL
    addi $t0, $t0, 400
    addi $t0, $t0, 140
    sw $t0, column_addr
    
    jal draw_column
 
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    j move_down_done

end_screen:
    lw $t0, ADDR_DSPL
    lw $t7, bg_color

    # Clear the board
    li $t2, 0
    li $t3, 16384
    
     clear_board:
      add $t4, $t0, $t2
      sw $t7, 0($t4)
      addi $t2, $t2, 4
      ble $t2, $t3, clear_board

      li $t7, 0xff0000

      ################
      # G
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 1056      # 8*128 + 7*4

      # row 0
      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)
      sw $t7, 12($t0)
      sw $t7, 16($t0)

      # row 1
      sw $t7, 128($t0)

      # row 2
      sw $t7, 256($t0)

      # row 3
      sw $t7, 384($t0)
      sw $t7, 396($t0)
      sw $t7, 400($t0)

      # row 4
      sw $t7, 512($t0)
      sw $t7, 528($t0)

      # row 5
      sw $t7, 640($t0)
      sw $t7, 656($t0)

      # row 6
      sw $t7, 768($t0)
      sw $t7, 772($t0)
      sw $t7, 776($t0)
      sw $t7, 780($t0)
      sw $t7, 784($t0)
      
      ################
      # O
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 1100      # 8*128 + 18*4

      # row 0
      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)
      sw $t7, 12($t0)
      sw $t7, 16($t0)

      # row 1
      sw $t7, 128($t0)
      sw $t7, 144($t0)

      # row 2
      sw $t7, 256($t0)
      sw $t7, 272($t0)

      # row 3
      sw $t7, 384($t0)
      sw $t7, 400($t0)

      # row 4
      sw $t7, 512($t0)
      sw $t7, 528($t0)

      # row 5
      sw $t7, 640($t0)
      sw $t7, 656($t0)

      # row 6
      sw $t7, 768($t0)
      sw $t7, 772($t0)
      sw $t7, 776($t0)
      sw $t7, 780($t0)
      sw $t7, 784($t0)

      li $t7, 0xffffffe
      
      ################
      # R
      ################
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 2360      # 18*128 + 12*4

      # row 0
      sw $t7, 0($t0)
      sw $t7, 4($t0)
      sw $t7, 8($t0)
      sw $t7, 12($t0)

      # row 1
      sw $t7, 128($t0)
      sw $t7, 144($t0)

      # row 2
      sw $t7, 256($t0)
      sw $t7, 272($t0)

      # row 3
      sw $t7, 384($t0)
      sw $t7, 388($t0)
      sw $t7, 392($t0)
      sw $t7, 396($t0)

      # row 4
      sw $t7, 512($t0)
      sw $t7, 528($t0)

      # row 5
      sw $t7, 640($t0)
      sw $t7, 656($t0)

      # row 6
      sw $t7, 768($t0)
      sw $t7, 784($t0)

    j end_game
    
end_game:

    lw $t8, ADDR_KBRD
    lw $t9, 0($t8)
    beq $t9, $zero, end_game   # Waiting until a key has been pressed

    lw $a0, 4($t8)
    li $t1, 0x72               # 'r'
    beq $a0, $t1, main         # restarting the game

    lw $a0, 4($t8)
    li $t1, 0x71               # 'q'
    beq $a0, $t1, quit_game    # quitting the game

    j end_game                 # neither q or r has been pressed so we loop back to start of end_game
 
# DRAWS the preview columns on the right of the playing field    
draw_preview_column: 
    lw $t0, ADDR_DSPL
    addi $t0, $t0, 2480                    # offset as grid 
        
    li $t1, 0 
    li $t7, 128
    mul $t7, $t1, $t7                      # column_x * 128 (vertical offset)
    add $t0, $t0, $t7  
        
    li $t2, 2
    la $t3, preview_colours
        
    li $t5, 0                              # index for the loop
    li $a1, 0                              # index for the outer loop
        
    draw_four_prev_columns: 
        beq $a1, 4, end_draw_prev_column
        
     draw_prev_column:
        beq $t5, 3, end_one_column
                
        cont_draw_prev:
        sll $t6, $t2, 2                    # column_y * 4 (horizontal offset)
        add $t8, $t0, $t6                  # base + horizontal
        li $t7, 128             
        mul $t7, $t7, $t5                  # 128 * index
        add $t8, $t8, $t7                  # base offset 
    
        sll $t9, $t5, 2                    # get color based on the index (top, middle, or bottom)
        add $t9, $t3, $t9
        lw $t9, 0($t9)
            
        sw $t9, 0($t8)
        addi $t5, $t5, 1 
        j draw_prev_column
            
        end_one_column: 
        li $t5, 0                           # reset the variable
        addi $t3, $t3, 12                   # move to next preview_colours array (since initialized consecutively)
        addi $a1, $a1, 1
            
        beq $a1, 1, larger_gap
        addi $t2, $t2, 2                    # move 2 cols to the right for next preview
        j draw_four_prev_columns
            
        larger_gap:
        addi $t2, $t2, 4
        j draw_four_prev_columns
        
    end_draw_prev_column:
        jr $ra
        
        
# SHIFT preview column colours
get_col_from_prev:
    # active <- preview1
    la $t0, preview_colours
    lw $t2, 0($t0)
    lw $t3, 4($t0)
    lw $t4, 8($t0)
    sw $t2, color_top   # load into top
    sw $t3, color_mid   # load into middle
    sw $t4, color_bot   # load into bottom
 
    # preview1 <- preview2
    la $t0, preview_colours2
    la $t1, preview_colours
    lw $t2, 0($t0)
    lw $t3, 4($t0)
    lw $t4, 8($t0)
    sw $t2, 0($t1)
    sw $t3, 4($t1)
    sw $t4, 8($t1)
 
    # preview2 <- preview3
    la $t0, preview_colours3
    la $t1, preview_colours2
    lw $t2, 0($t0)
    lw $t3, 4($t0)
    lw $t4, 8($t0)
    sw $t2, 0($t1)
    sw $t3, 4($t1)
    sw $t4, 8($t1)
 
    # preview3 <- preview4
    la $t0, preview_colours4
    la $t1, preview_colours3
    lw $t2, 0($t0)
    lw $t3, 4($t0)
    lw $t4, 8($t0)
    sw $t2, 0($t1)
    sw $t3, 4($t1)
    sw $t4, 8($t1)
 
    jr $ra


# RANDOMIZE the last preview column
randomize_colors:
    la $t0, preview_colours4                 # only the fourth one gets randomized
    li $t1, 0                                # loop variable 
    la $t4, colors                           # get the existing colours
    
    random_color_loop: 
        beq $t1, 3, end_color_loop
        
        li $v0, 42
        li $a0, 0                           # result
        li $a1, 6                           # up to 5 (0 - 5)
        syscall                             # result in a0 
        
        sll $t2, $a0, 2                     # multiply index by 4
        add $t2, $t2, $t4                   # add base address of colors 
        lw $t2, 0($t2)                      # loads the colour into t2
        
        sll $t3, $t1, 2                     # multiply index by 4 
        add $t3, $t0, $t3                   # move the address of the colour register 
        sw $t2, 0($t3)                      # store color
        
        addi $t1, $t1, 1
        j random_color_loop
        
    end_color_loop:
    jr $ra

done:
  jr $ra
    
# SAVE the current column and retrieve it later  
save_colour:
    addi $sp, $sp, -4                         # stack pointer
    sw $ra, 0($sp)
    
    lw $t1, is_it_saved                       # contains if there is a colour saved 
    
    beq $t1, 0, save_curr_color               # otherwise set the current columns colour to what was saved 
    
    la $t2, saved_color                       # contains the colours of the saved colour column
    lw $t4, 0($t2)                            # saved top
    lw $t5, 4($t2)                            # saved mid 
    lw $t6, 8($t2)                            # saved bot

    lw $t0, column_addr
    lw $t7 0($t0)
    lw $t8 128($t0)
    lw $t9 256($t0)
    
    sw $t4, color_top                         # write saved colours into active
    sw $t5, color_mid
    sw $t6, color_bot
    
    sw $t7, 0($t2)
    sw $t8, 4($t2)
    sw $t9, 8($t2)

    jal draw_column
    jal draw_save_column
    
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra
    
    
    save_curr_color:
      la $t2, saved_color
      
      lw $t4, color_top
      sw $t4, 0($t2)
      
      lw $t4, color_mid
      sw $t4, 4($t2)
      
      lw $t4, color_bot
      sw $t4, 8($t2)
     
      li $t1, 1                             # save it in the variable that there is a colour saved
      sw $t1, is_it_saved
     
      jal erase_column
      jal spawn_new_column                  # spawn a new column
        
      jal draw_save_column
     
      lw $ra, 0($sp)
      addi $sp, $sp, 4
      jr $ra

    draw_save_column:
      lw $t0, ADDR_DSPL
      addi $t0, $t0, 696
            
      la $t3, saved_color
            
      li $t5, 0                           # index for the loop
    
    cont_draw_save:
      beq $t5, 3, end_save_column
           
      li $t7, 128                         # vertical offset (t5 * 128)
      mul $t7, $t7, $t5
      add $t8, $t0, $t7                   # pixel address for this row
     
      sll $t9, $t5, 2                     # load color for this row
      add $t9, $t3, $t9
      lw $t9, 0($t9)
     
      sw $t9, 0($t8)
     
      addi $t5, $t5, 1 
      j cont_draw_save
        
    end_save_column:
       jr $ra
       
check_matching: #532 to 2836, 552 to 2856
  addi $sp, $sp, -4
  sw   $ra, 0($sp)

  li $t1, 0
  sw $t1, delete_count             # In the beginning we set delete_count 0
  
  lw $t8, ADDR_DSPL
  addi $t6, $t8, 532               # The first address we need to start checking for matches
  lw $t9, bg_color

  la $t4, grid
  li $t5, 0

  li $s0, 19 # number of rows

vertical_loop:
  move $t0, $t6
  li $s1, 6 # number of columnse
  
horizontal_loop:
  # for each pixel we check 4 possible matching situations, this is sufficant since we are checking all pixels so no matching is missed.
  
  jal check_right
  jal check_vertical
  jal check_diagonal_down_right
  jal check_diagonal_down_left

  addi $t0, $t0, 4
  addi $s1, $s1, -1
  bgtz $s1, horizontal_loop

  addi $t6, $t6, 128
  addi $s0, $s0, -1
  bgtz $s0, vertical_loop

  lw   $ra, 0($sp)
  addi $sp, $sp, 4
  jr   $ra

check_right:
  lw $t1, 0($t0)    # first pixel
  lw $t2, 4($t0)    # second pixel (1 right of first)
  lw $t3, 8($t0)    # third pixel (2 right of first)

  beq $t1, $t9, check_right_done   # if first pixel is empty, we are done checking
  bne $t1, $t2, check_right_done   # if second pixel is not same color as first, we are done checking
  bne $t1, $t3, check_right_done   # if third pixel is not same color as third, we are done checking

  # if we have reached here, it means we have matching and we store the addresses of these 3 pixels in the grid for deletion
  
  add $t7, $t4, $t5
    
  sw $t0, 0($t7)
    
  addi $t1, $t0, 4
  sw $t1, 4($t7)
    
  addi $t1, $t0, 8
  sw $t1, 8($t7)

  # increasing the number of elements we need to delete_count
  
  lw $t1, delete_count
  addi $t1, $t1, 3
  sw $t1, delete_count
  
  addi $t5, $t5, 12

check_right_done:
  jr $ra   

check_vertical:
  lw $t1, 0($t0)      # first pixel 
  lw $t2, 128($t0)    # second pixel (1 below the first)
  lw $t3, 256($t0)    # third pixel (2 below the first)

  beq $t1, $t9, check_vertical_done   # if first pixel is empty, we are done checking
  bne $t1, $t2, check_vertical_done   # if second pixel is not same color as first, we are done checking
  bne $t1, $t3, check_vertical_done   # if third pixel is not same color as third, we are done checking 

  # if we have reached here, it means we have matching and we store the addresses of these 3 pixels in the grid for deletion
  
  add $t7, $t4, $t5
  sw $t0, 0($t7)

  addi $t1, $t0, 128
  sw $t1, 4($t7)

  addi $t1, $t0, 256
  sw $t1, 8($t7)

  # increasing the number of elements we need to delete_count

  lw $t1, delete_count
  addi $t1, $t1, 3
  sw $t1, delete_count

  addi $t5, $t5, 12

check_vertical_done:
  jr $ra   

check_diagonal_down_right:
  lw $t1, 0($t0)      # first pixel
  lw $t2, 132($t0)    # second pixel (1 right and 1 below the first)
  lw $t3, 264($t0)    # third pixel (2 right and 2 below the first)

  beq $t1, $t9, check_diagonal_dr_done   # if first pixel is empty, we are done checking
  bne $t1, $t2, check_diagonal_dr_done   # if second pixel is not same color as first, we are done checking
  bne $t1, $t3, check_diagonal_dr_done   # if third pixel is not same color as third, we are done checking

  # if we have reached here, it means we have matching and we store the addresses of these 3 pixels in the grid for deletion
  
  add $t7, $t4, $t5
  sw $t0, 0($t7)

  addi $t1, $t0, 132
  sw $t1, 4($t7)

  addi $t1, $t0, 264
  sw $t1, 8($t7)

  # increasing the number of elements we need to delete_count

  lw $t1, delete_count
  addi $t1, $t1, 3
  sw $t1, delete_count

  addi $t5, $t5, 12

check_diagonal_dr_done:
  jr $ra 
  
check_diagonal_down_left:
  lw $t1, 0($t0)      # first pixel
  lw $t2, 124($t0)    # second pixel (1 left and 1 below the first)
  lw $t3, 248($t0)    # third pixel (2 left and 2 below the first)

  beq $t1, $t9, check_diagonal_dl_done   # if first pixel is empty, we are done checking
  bne $t1, $t2, check_diagonal_dl_done   # if second pixel is not same color as first, we are done checking
  bne $t1, $t3, check_diagonal_dl_done   # if third pixel is not same color as third, we are done checking

  # if we have reached here, it means we have matching and we store the addresses of these 3 pixels in the grid for deletion
  
  add $t7, $t4, $t5
  sw $t0, 0($t7)

  addi $t1, $t0, 124
  sw $t1, 4($t7)

  addi $t1, $t0, 248
  sw $t1, 8($t7)

  # increasing the number of elements we need to delete_count

  lw $t1, delete_count
  addi $t1, $t1, 3
  sw $t1, delete_count

  addi $t5, $t5, 12
  
check_diagonal_dl_done:
  jr $ra 
  
delete_marked:
  la $t7, grid
  lw $t6, delete_count
  li $t5, 0
  lw $t4, bg_color

  beq $t6, $zero, delete_done    # we don't have to delete anything so we are done with delete

  la $t2, gravity_speed          # we have at least 3 matchings so we have elements to delete, therefore we increase the gravity speed
  lw $t1, gravity_speed
  addi $t1, $t1, -1
  sw $t1, 0($t2)

delete_loop:                     # iterating through the addresses in the grid, and erasing the pixels in those addresses
  add $t8, $t7, $t5
  lw  $t9, 0($t8)
  sw  $t4, 0($t9)
  
  addi $t5, $t5, 4               # next address in the grid
  addi $t6, $t6, -1              # decreasing the number of elements we need to delete
  bgtz $t6, delete_loop
  
delete_done:
  jr $ra
  
apply_gravity:                  # iterating through every address in the game board from right bottom to the top left
  addi $sp, $sp, -4
  sw $ra, 0($sp)
  
  lw $t8, ADDR_DSPL
  addi $s2, $t8, 2856

  li $s0, 19 # number of rows

vertical_loop_up:
  move $t0, $s2
  li $s1, 6 # number of columns
  
horizontal_loop_up:
  jal pixel_move_down

  addi $t0, $t0, -4
  addi $s1, $s1, -1
  bgtz $s1, horizontal_loop_up

  addi $s2, $s2, -128
  addi $s0, $s0, -1
  bgtz $s0, vertical_loop_up

  lw $ra, 0($sp)
  addi $sp, $sp, 4
  jr $ra

pixel_move_down:
  addi $sp, $sp, -8
  sw $ra, 0($sp)
  sw $t0, 4($sp)

  lw $t1, 0($t0)
  lw $t2, bg_color
  beq $t1, $t2, pixel_move_down_done          # if the pixel is empty, we do nothing we are done
    
pixel_fall_loop:
  jal can_pixel_move_down                     # checking if the pixel can move down
  bne  $v0, $zero, pixel_move_down_done
  
  jal erase_pixel                             # deleting the pixel from the old location
  addi $t0, $t0, 128
  jal draw_pixel                              # drawing the pixel to the new location
  j pixel_fall_loop                           # we have moved the pixel 1 down, now we are checking we can move it again
      
can_pixel_move_down:
  lw $t7, border_color
  lw $t2, bg_color
  
  lw $t1, 128($t0)
  
  beq $t1, $t7, pixel_blocked_down           # if the pixel below the current pixel is border, we are blocked
  bne $t1, $t2, pixel_blocked_down           # if the pixel below the current pixel is any other color than the back ground color, we are blocked
  
  li $v0, 0                                  # v0 is set to 0, indicating we aren't blocked so we can move down
  jr $ra
      
pixel_blocked_down:
  li $v0, 1                                  # v0 is set to 1, indicating we are blocked so we can not move down
  jr $ra
  
pixel_move_down_done:
  lw $t0, 4($sp)
  lw $ra, 0($sp)
  addi $sp, $sp, 8
  jr $ra

erase_pixel:
  lw $t3, 0($t0)
  lw $t2, bg_color
  sw $t2, 0($t0)
  jr $ra

draw_pixel:
  sw $t3, 0($t0)
  jr $ra
  