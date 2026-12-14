module MiniNBody

using StaticArrays: SVector
export ParticleSystem, nparticles, spatial_dim, masses, positions, velocities

include("system.jl")

end
