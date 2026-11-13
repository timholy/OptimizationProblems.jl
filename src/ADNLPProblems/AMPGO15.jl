export AMPGO15

function AMPGO15(; n::Int = default_nvar, type::Type{T} = Float64, kwargs...) where {T}
  function f(x)
    n = length(x)
    # (x^2 - 5x + 6) / (x^2 + 1) with x = tan(θ) is 7/2 + 5/2 (cos 2θ - sin 2θ), written so that
    # x occurs once
    return 7 // 2 + 5 / sqrt(2) * cos(2 * atan(x[1]) + pi / 4)
  end
  x0 = T[-5]
  return ADNLPModels.ADNLPModel(f, x0, name = "AMPGO15"; kwargs...)
end
