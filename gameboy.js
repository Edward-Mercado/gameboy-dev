function exponentiation(base, exponent) {
    let b = base
    let a = 0
    let c = b
    let d = exponent

    d--
    
    while(d !== 0) { // .exponent_loop
        while(c!==0) {
            a+=b
            c--
        }
        c = a
        a-=c
        d--
    }
    a+=c
    return a
}

console.log(exponentiation(2, 5))

/*
5*5*5

*/