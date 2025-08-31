# Rump-like polynomial (integer form)
function rump(x, y)
    return (1335 - 4*x^2) * y^6 + 4 * x^2 * (11*x^2*y^2 - 121*y^4 - 2) + 22 * y^8
end

x = 77617
y = 33096

value = rump(x, y)
println(value)

value = rump(Float32(x), Float32(y))
println(value)

value = rump(Float64(x), Float64(y))
println(value)
