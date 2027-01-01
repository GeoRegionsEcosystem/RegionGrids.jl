# Cheap check used to skip in() for points that are clearly outside the bounds of `geo`.
# The margin allows for the rounding of coordinates to `sigdigits` done by in()
@inline function inbounds_geo(pnt,geo,sigdigits=10)
    tol = exp10(3-sigdigits)
    return (geo.S-tol <= pnt[2] <= geo.N+tol) && (mod(pnt[1]-geo.W+tol,360) <= geo.E-geo.W+2tol)
end