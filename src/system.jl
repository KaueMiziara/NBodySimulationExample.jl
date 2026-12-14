struct ParticleSystem{D,T<:Real}
    masses::Vector{T}
    positions::Vector{SVector{D,T}}
    velocities::Vector{SVector{D,T}}

    function ParticleSystem{D,T}(
        masses::AbstractVector{T},
        positions::AbstractVector{SVector{D,T}},
        velocities::AbstractVector{SVector{D,T}},
    ) where {D,T<:Real}
        if !(length(masses) == length(positions) == length(velocities))
            throw(DimensionMismatch("All arguments must have the same length"))
        end

        if length(masses) == 0
            throw(ArgumentError("There must be at least one particle."))
        end

        all(>(0), masses) || throw(ArgumentError("Masses must be positive"))

        return new{D,T}(masses, positions, velocities)
    end
end

function ParticleSystem(
    masses::AbstractVector{T1},
    positions::AbstractVector{SVector{D,T2}},
    velocities::AbstractVector{SVector{D,T3}},
) where {D,T1<:Real,T2<:Real,T3<:Real}
    T = float(promote_type(T1, T2, T3))

    return ParticleSystem{D,T}(
        Vector{T}(masses), Vector{SVector{D,T}}(positions), Vector{SVector{D,T}}(velocities)
    )
end

nparticles(sys::ParticleSystem) = length(sys.positions)

spatial_dim(::ParticleSystem{D}) where {D} = D

masses(sys::ParticleSystem) = sys.masses

positions(sys::ParticleSystem) = sys.positions

velocities(sys::ParticleSystem) = sys.velocities

function Base.copy(sys::ParticleSystem{D,T}) where {D,T}
    return ParticleSystem{D,T}(copy(sys.masses), copy(sys.positions), copy(sys.velocities))
end
