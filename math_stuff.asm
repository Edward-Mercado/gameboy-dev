SECTION "Header", ROM0[$100]
  jp Exponentiation
  ds $150 - @, 0 ; Make room for the header

Multiplication:
  ld a, 0 ; product
  ld b, 4 ; factor
  ld d, 3 ; factor
  
  .loop
    add a, d
    dec b
    jr nz, .loop
    jr z, .done
  
  .done
    jr .done
    
Division: 
  ld a, 10 ; dividend
  ld b, 0 ; quotient
  ld d, 2 ; divisor
  
  .loop
    inc b
    sub a, d
    jr nz, .loop
    
  .done 
    jr .done
    
Exponentiation:
  ld b, 5 ; base
  ld a, 0 ; power
  ld c, b ; counter
  ld d, 3 ; exponent
  
  dec d
  
  .multi_loop
    add a, b
    dec c
    jr nz, .multi_loop
    
  .expo_loop
    ld c, a
    sub a, c
    dec d
    jr nz, .multi_loop
  
  add a, c
  .done
    jr .done