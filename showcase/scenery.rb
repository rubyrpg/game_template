module Showcase
  AMBIENT_STRENGTH = 0.75

  module Scenery
    def self.create
      create_light
      create_ground
      create_walls
    end

    def self.create_light
      Engine::GameObject.create(
        name: "Direction Light",
        rotation: CGLM::Vec3[-45, -40, 0],
        components: [
          Engine::Components::DirectionLight.create(
            colour: CGLM::Vec3[1.4, 1.4, 1.2],
            cast_shadows: true,
            shadow_distance: 30.0
          )
        ])
    end

    def self.create_ground
      # default: UV-mapped surface with a normal map for tile detail
      ground_material = Engine::Material.create(shader: Engine::Shader.default)
      ground_material.set_vec3("baseColour", CGLM::Vec3[0.1, 0.1, 0.3])
      ground_material.set_texture("normalMap", Engine::Texture.for("assets/textures/tiles_normal.png"))
      ground_material.set_float("specularStrength", 0.9)
      ground_material.set_float("specularPower", 64.0)
      ground_material.set_float("roughness", 0.7)
      ground_material.set_float("ambientStrength", AMBIENT_STRENGTH)

      tile_size = 5
      grid_size = 10
      offset = (grid_size * tile_size) / 2.0 - tile_size / 2.0

      grid_size.times do |x|
        grid_size.times do |z|
          Engine::StandardObjects::Plane.create(
            pos: CGLM::Vec3[x * tile_size - offset, 0, -(z * tile_size - offset)],
            rotation: CGLM::Vec3[90, 0, 0],
            scale: CGLM::Vec3[tile_size, tile_size, tile_size],
            material: ground_material
          )
        end
      end
    end

    def self.create_walls
      Engine::StandardObjects::Cube.create(pos: CGLM::Vec3[0, 2, -15], scale: CGLM::Vec3[30, 5, 0.5], material: wall_material)
      Engine::StandardObjects::Cube.create(pos: CGLM::Vec3[0, 2, 15], scale: CGLM::Vec3[30, 5, 0.5], material: wall_material)
      Engine::StandardObjects::Cube.create(pos: CGLM::Vec3[-15, 2, 0], scale: CGLM::Vec3[0.5, 5, 30], material: wall_material)
      Engine::StandardObjects::Cube.create(pos: CGLM::Vec3[15, 2, 0], scale: CGLM::Vec3[0.5, 5, 30], material: wall_material)

      # Roof strip at the back
      Engine::StandardObjects::Cube.create(
        pos: CGLM::Vec3[0, 4, -12.5],
        scale: CGLM::Vec3[30, 0.3, 5],
        material: wall_material
      )
    end

    # -- Materials --

    def self.wall_material
      @wall_material ||= begin
        # default: plain coloured surface, no texture
        mat = Engine::Material.create(shader: Engine::Shader.default)
        mat.set_vec3("baseColour", CGLM::Vec3[0.6, 0.15, 0.15])
        mat.set_float("ambientStrength", AMBIENT_STRENGTH)
        mat.set_float("specularStrength", 0.1)
        mat.set_float("roughness", 1.0)
        mat
      end
    end
  end
end
