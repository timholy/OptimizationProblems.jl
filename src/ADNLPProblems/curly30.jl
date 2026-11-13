export curly30

function curly30(; n::Int = default_nvar, type::Type{T} = Float64, kwargs...) where {T}
  n < 2 && @warn("curly: number of variables must be ≥ 2")
  n = max(2, n)
  b = 30
  function f(x; n = n, b = b)
    q(s) = (s^2 - 10)^2 - 100 - s / 10
    return sum(q(sum(x[j] for j = i:min(i + b, n))) for i = 1:n)
  end
  x0 = T[1.0e-4 * i / (n + 1) for i = 1:n]
  return ADNLPModels.ADNLPModel(f, x0, name = "curly30"; kwargs...)
end
