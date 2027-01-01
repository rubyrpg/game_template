module Farming
  module Scenery
    def self.create
      create_sun
      create_ground
      create_fields
      create_crops
      create_decorations
    end

    def self.create_sun
      Engine::GameObject.create(
        name: "Sun",
        rotation: CGLM::Vec3[-50, 150, 0],
        components: [
          Engine::Components::DirectionLight.create(
            colour: CGLM::Vec3[1.3, 1.25, 0.95],
            cast_shadows: true,
            shadow_distance: 30.0
          )
        ])
    end

    def self.create_ground
      # Grass base: 24x24 grid centered on origin
      (-12..11).each do |x|
        (-12..11).each do |z|
          place("ground_grass", CGLM::Vec3[x, 0, z])
        end
      end
    end

    def self.create_fields
      field_positions = [
        { ox: -4, oz: -4 },  # NW (far left, far back)
        { ox:  1, oz: -4 },  # NE (far right, far back)
        { ox: -4, oz:  1 },  # SW (far left, near)
        { ox:  1, oz:  1 },  # SE (far right, near)
      ]

      field_positions.each do |field|
        4.times do |dx|
          4.times do |dz|
            place("crops_dirtDoubleRow", CGLM::Vec3[field[:ox] + dx, 0.001, field[:oz] + dz], material: field_mat)
          end
        end
      end

      # Paths between the fields
      # Horizontal path (along X) at z = -0.5 and z = 0.5
      (-4..4).each do |x|
        place("ground_pathStraight", CGLM::Vec3[x, 0.001, 0], rotation: CGLM::Vec3[0, 90, 0])
      end

      # Vertical path (along Z) at x = -0.5 and x = 0.5
      (-4..4).each do |z|
        place("ground_pathStraight", CGLM::Vec3[0, 0.001, z])
      end

      # Cross in the center
      place("ground_pathCross", CGLM::Vec3[0, 0.002, 0])
    end

    def self.create_crops
      # Field 1 (NW) - Wheat
      (-4..-1).each do |x|
        (-4..-1).each do |z|
          place("crops_wheatStageB", CGLM::Vec3[x, -0.05, z], material: crop_mat)
        end
      end

      # Field 2 (NE) - Corn at various stages
      corn_stages = %w[crops_cornStageA crops_cornStageB crops_cornStageC crops_cornStageD]
      (1..4).each do |x|
        (-4..-1).each_with_index do |z, i|
          place(corn_stages[i], CGLM::Vec3[x, -0.05, z], material: crop_mat)
        end
      end

      # Field 3 (SW) - Carrots and turnips
      (-4..-1).each do |x|
        (1..4).each do |z|
          crop = (x + z).even? ? "crop_carrot" : "crop_turnip"
          place(crop, CGLM::Vec3[x, -0.05, z], material: crop_mat)
        end
      end

      # Field 4 (SE) - Pumpkins and melons
      (1..4).each do |x|
        (1..4).each do |z|
          crop = (x + z).even? ? "crop_pumpkin" : "crop_melon"
          place(crop, CGLM::Vec3[x, -0.05, z], material: crop_mat)
        end
      end
    end

    def self.create_decorations
      # Trees near the farm
      trees = %w[tree_oak tree_default tree_detailed tree_fat tree_simple]
      [[-7, -7], [-7, 0], [-7, 6], [7, -7], [7, 0], [7, 6], [0, -7], [3, 7]].each_with_index do |(x, z), i|
        place(trees[i % trees.length], CGLM::Vec3[x, 0, z])
      end

      # Tree line around the perimeter to break up the skyline
      treeline = [
        # North side
        ["tree_oak",      -8.7, -9.3], ["tree_simple",   -8.1, -10.1], ["tree_tall",    -7.1, -8.8],
        ["tree_cone",     -6.5, -9.7], ["tree_detailed", -5.8, -9.5],  ["tree_thin",    -5.0, -10.2],
        ["tree_cone",     -4.2, -8.7], ["tree_default",  -3.6, -9.8],  ["tree_fat",     -2.9, -9.4],
        ["tree_oak",      -2.1, -10.0],["tree_simple",   -1.3, -8.9],  ["tree_tall",    -0.5, -9.7],
        ["tree_thin",      0.4, -9.6], ["tree_detailed",  1.1, -10.3], ["tree_oak",      1.7, -8.8],
        ["tree_fat",       2.5, -9.9], ["tree_default",   3.2, -9.2],  ["tree_cone",     3.9, -10.1],
        ["tree_fat",       4.6, -8.6], ["tree_simple",    5.3, -9.8],  ["tree_tall",     5.9, -9.4],
        ["tree_thin",      6.5, -10.0],["tree_detailed",  7.1, -9.0],  ["tree_oak",      7.8, -9.6],
        ["tree_cone",      8.3, -8.7], ["tree_default",   8.9, -9.5],
        # South side
        ["tree_default",  -8.4,  9.1], ["tree_oak",      -7.8,  9.8], ["tree_thin",    -7.2,  9.6],
        ["tree_fat",      -6.4, 10.1], ["tree_oak",      -5.5,  8.8], ["tree_cone",    -4.8,  9.5],
        ["tree_tall",     -4.1,  9.3], ["tree_detailed", -3.3, 10.0], ["tree_fat",     -2.6,  9.7],
        ["tree_simple",   -1.9,  8.9], ["tree_detailed", -1.2,  8.9], ["tree_tall",    -0.4,  9.8],
        ["tree_simple",    0.3,  9.4], ["tree_thin",      0.9, 10.2], ["tree_cone",     1.8,  9.0],
        ["tree_default",   2.6,  9.7], ["tree_oak",       3.4,  9.5], ["tree_fat",      4.1, 10.1],
        ["tree_thin",      4.7,  8.7], ["tree_tall",      5.4,  9.6], ["tree_default",  6.1,  9.2],
        ["tree_cone",      6.8, 10.0], ["tree_fat",       7.5,  9.6], ["tree_simple",   8.1,  8.8],
        ["tree_tall",      8.6,  8.9], ["tree_oak",       9.2,  9.5],
        # West side
        ["tree_detailed", -9.4, -7.3], ["tree_fat",     -10.1, -6.5], ["tree_simple",  -8.8, -5.6],
        ["tree_tall",     -9.7, -4.8], ["tree_oak",      -9.6, -3.9], ["tree_thin",   -10.2, -3.1],
        ["tree_cone",     -8.7, -2.1], ["tree_default",  -9.5, -1.3], ["tree_tall",    -9.3, -0.4],
        ["tree_oak",     -10.0,  0.4], ["tree_fat",      -8.9,  1.3], ["tree_detailed",-9.8,  2.0],
        ["tree_thin",     -9.5,  2.8], ["tree_cone",     -8.7,  3.6], ["tree_default", -8.6,  4.5],
        ["tree_simple",   -9.4,  5.3], ["tree_oak",      -9.2,  6.1], ["tree_tall",   -10.1,  6.8],
        ["tree_detailed", -8.8,  7.6], ["tree_fat",      -9.6,  8.3],
        # East side
        ["tree_fat",       9.3, -7.5], ["tree_cone",     10.0, -6.7], ["tree_oak",      8.7, -5.8],
        ["tree_simple",    9.6, -5.0], ["tree_tall",      9.5, -4.1], ["tree_default", 10.2, -3.3],
        ["tree_simple",    8.9, -2.3], ["tree_thin",      9.7, -1.5], ["tree_cone",     9.2, -0.6],
        ["tree_oak",      10.0,  0.2], ["tree_detailed",  9.6,  1.1], ["tree_fat",      8.8,  1.9],
        ["tree_default",   8.8,  2.7], ["tree_tall",      9.5,  3.5], ["tree_thin",     9.4,  4.4],
        ["tree_cone",     10.1,  5.2], ["tree_fat",       8.6,  6.0], ["tree_simple",   9.3,  6.7],
        ["tree_oak",       9.1,  7.4], ["tree_detailed", 10.0,  8.1],
      ]
      scales = [0.8, 1.0, 1.2, 0.9, 1.1, 0.7, 1.3, 1.0, 0.85, 1.15, 0.75, 1.25, 0.95, 1.05]
      treeline.each_with_index do |(type, x, z), i|
        s = scales[i % scales.length]
        place(type, CGLM::Vec3[x, 0, z], scale: CGLM::Vec3[s, s, s])
      end

      # Fences along the farm perimeter
      # Front (south) fence between corners
      (-4..4).each do |x|
        place("fence_simple", CGLM::Vec3[x, 0, 5])
      end

      # East fence between corners
      (-4..4).each do |z|
        place("fence_simple", CGLM::Vec3[5, 0, z], rotation: CGLM::Vec3[0, -90, 0])
      end

      # North fence between corners
      (-4..4).each do |x|
        place("fence_simple", CGLM::Vec3[x, 0, -5], rotation: CGLM::Vec3[0, 180, 0])
      end

      # West fence between corners
      (-4..4).each do |z|
        place("fence_simple", CGLM::Vec3[-5, 0, z], rotation: CGLM::Vec3[0, 90, 0])
      end

      # Corner pieces
      place("fence_corner", CGLM::Vec3[-5, 0, 5])                                  # front-left
      place("fence_corner", CGLM::Vec3[5, 0, 5], rotation: CGLM::Vec3[0, -90, 0])     # front-right
      place("fence_corner", CGLM::Vec3[-5, 0, -5], rotation: CGLM::Vec3[0, 90, 0])    # back-left
      place("fence_corner", CGLM::Vec3[5, 0, -5], rotation: CGLM::Vec3[0, 180, 0])    # back-right

      # Tractor parked by the fields
      Engine::GameObject.create(
        name: "tractor",
        pos: CGLM::Vec3[-7, 0, 3],
        rotation: CGLM::Vec3[0, 45, 0],
        components: [
          Engine::Components::MeshRenderer.create(
            mesh: Engine::Mesh.for("assets/vehicles-kit/tractor"),
            material: vehicle_mat
          )
        ])

      # Farm props
      place("log_stack", CGLM::Vec3[6, 0, -3])
      place("pot_large", CGLM::Vec3[6, 0, 4])
      place("pot_small", CGLM::Vec3[6.5, 0, 3.5])
      place("sign", CGLM::Vec3[-3, 0, 6], rotation: CGLM::Vec3[0, 180, 0])
      place("stump_round", CGLM::Vec3[7, 0, 0])
      place("campfire_stones", CGLM::Vec3[7, 0, -6])

      # Animals
      place_animal("animal-horse", CGLM::Vec3[-7, 0, -2], rotation: CGLM::Vec3[0, 60, 0])
      place_animal("animal-dog", CGLM::Vec3[7, 0, 2], rotation: CGLM::Vec3[0, -45, 0])
      place_animal("animal-bison", CGLM::Vec3[-7, 0, -5], rotation: CGLM::Vec3[0, 30, 0])
      place_animal("animal-horse", CGLM::Vec3[7, 0, -4], rotation: CGLM::Vec3[0, -90, 0])
    end

    def self.place_animal(name, pos, rotation: CGLM::Vec3[0, 0, 0])
      Engine::GameObject.create(
        name: name,
        pos: pos,
        rotation: rotation,
        components: [
          Engine::Components::MeshRenderer.create(
            mesh: Engine::Mesh.for("assets/animals/#{name}"),
            material: prototype_mat
          )
        ])
    end

    # -- Helpers --

    def self.place(name, pos, rotation: CGLM::Vec3[0, 0, 0], scale: CGLM::Vec3[1, 1, 1], material: nature_mat)
      Engine::GameObject.create(
        name: name,
        pos: pos,
        rotation: rotation,
        scale: scale,
        components: [
          Engine::Components::MeshRenderer.create(
            mesh: Engine::Mesh.for("assets/nature/#{name}"),
            material: material
          )
        ])
    end

    # -- Materials --

    def self.nature_mat
      @nature_mat ||= begin
        # vertex_lit: these models use per-vertex colours baked into the mesh, not UV textures
        mat = Engine::Material.create(shader: Engine::Shader.vertex_lit)
        mat.set_float("roughness", 1.0)
        mat.set_float("diffuseStrength", 0.5)
        mat.set_float("specularStrength", 0.1)
        mat.set_float("specularPower", 32.0)
        mat
      end
    end

    def self.vehicle_mat
      @vehicle_mat ||= begin
        # default: UV-mapped model with a colour texture
        mat = Engine::Material.create(shader: Engine::Shader.default)
        mat.set_vec3("baseColour", CGLM::Vec3[1, 1, 1])
        mat.set_texture("image", Engine::Texture.for("assets/textures/car-colormap.png"))
        mat.set_float("ambientStrength", 0.5)
        mat.set_float("specularStrength", 0.3)
        mat.set_float("roughness", 0.8)
        mat
      end
    end

    def self.prototype_mat
      @prototype_mat ||= begin
        # default: UV-mapped model with a colour texture
        mat = Engine::Material.create(shader: Engine::Shader.default)
        mat.set_vec3("baseColour", CGLM::Vec3[1, 1, 1])
        mat.set_texture("image", Engine::Texture.for("assets/textures/colormap.png"))
        mat.set_float("ambientStrength", 0.5)
        mat.set_float("specularStrength", 0.1)
        mat.set_float("roughness", 1.0)
        mat
      end
    end

    def self.field_mat
      @field_mat ||= begin
        # vertex_lit: dirt tiles use per-vertex colours, not UV textures
        mat = Engine::Material.create(shader: Engine::Shader.vertex_lit)
        mat.set_float("roughness", 0.15)
        mat.set_float("diffuseStrength", 0.5)
        mat.set_float("specularStrength", 2.0)
        mat.set_float("specularPower", 16.0)
        mat
      end
    end

    def self.crop_mat
      @crop_mat ||= begin
        # vertex_lit: crop models use per-vertex colours, not UV textures
        mat = Engine::Material.create(shader: Engine::Shader.vertex_lit)
        mat.set_float("roughness", 0.8)
        mat.set_float("diffuseStrength", 0.5)
        mat.set_float("specularStrength", 0.3)
        mat.set_float("specularPower", 32.0)
        mat
      end
    end
  end
end
