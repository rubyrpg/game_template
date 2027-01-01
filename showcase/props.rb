module Showcase
  module Props
    def self.create_platform
      # default: plain coloured surface, no texture
      platform_material = Engine::Material.create(shader: Engine::Shader.default)
      platform_material.set_vec3("baseColour", CGLM::Vec3[0.75, 0.75, 0.75])
      platform_material.set_float("ambientStrength", AMBIENT_STRENGTH)
      platform_material.set_float("specularStrength", 0.1)
      platform_material.set_float("roughness", 1.0)

      Engine::StandardObjects::Cube.create(pos: CGLM::Vec3[0, 0.5, 0], scale: CGLM::Vec3[5, 1, 5], material: platform_material)

      (-1..1).each { |x| place("buildings", "stairs", CGLM::Vec3[x, 0, 3], rotation: CGLM::Vec3[0, -90, 0]) }
      (-1..1).each { |x| place("buildings", "stairs", CGLM::Vec3[x, 0, -3], rotation: CGLM::Vec3[0, 90, 0]) }
      (-1..1).each { |z| place("buildings", "stairs", CGLM::Vec3[-3, 0, z]) }
      (-1..1).each { |z| place("buildings", "stairs", CGLM::Vec3[3, 0, z], rotation: CGLM::Vec3[0, 180, 0]) }

      place("props", "flag", CGLM::Vec3[0, 1, 0])
    end

    def self.create_light_display
      spot_colours = [
        CGLM::Vec3[1.0, 0.3, 0.3],  # red
        CGLM::Vec3[0.3, 1.0, 0.3],  # green
        CGLM::Vec3[0.3, 0.3, 1.0],  # blue
        CGLM::Vec3[1.0, 1.0, 0.3],  # yellow
        CGLM::Vec3[1.0, 0.3, 1.0],  # magenta
      ]
      spot_colours.each_with_index do |colour, i|
        x = -10 + i * 5
        Engine::GameObject.create(
          name: "Spot Light #{i}",
          pos: CGLM::Vec3[x, 3.8, -13.5],
          rotation: CGLM::Vec3[-90, 0, 0],
          components: [
            Engine::Components::SpotLight.create(
              range: 15,
              colour: colour,
              inner_angle: 15,
              outer_angle: 30,
              cast_shadows: true
            )
          ])
      end

      place("vehicles", "vehicle", CGLM::Vec3[-10, 0, -13.5], rotation: CGLM::Vec3[0, 45, 0])
      place("props", "crate-color", CGLM::Vec3[-5, 0, -13.5])
      place("props", "crate-color", CGLM::Vec3[-4.5, 0, -13], rotation: CGLM::Vec3[0, 30, 0])
      place("props", "crate-color", CGLM::Vec3[-4.8, 1, -13.2], rotation: CGLM::Vec3[0, 15, 0], components: [BobAndSpin.create])
      place("animals", "animal-dog", CGLM::Vec3[-0.5, 0, -13.5], rotation: CGLM::Vec3[0, -30, 0])
      place("animals", "animal-horse", CGLM::Vec3[1, 0, -13.5], rotation: CGLM::Vec3[0, 60, 0])
      place("props", "weapon-sword", CGLM::Vec3[5, 0.5, -13.5], rotation: CGLM::Vec3[0, 0, -45], components: [BobAndSpin.create])
      place("geometry", "shape-cylinder", CGLM::Vec3[10, 0, -13.5], scale: CGLM::Vec3[1.5, 0.3, 1.5])
      place("props", "figurine", CGLM::Vec3[10, 0.3, -13.5])
    end

    def self.create_shapes_gallery
      place("geometry", "shape-cube", CGLM::Vec3[-10, 0, 13])
      place("geometry", "shape-cube-half", CGLM::Vec3[-7, 0, 13])
      place("geometry", "shape-cube-rounded", CGLM::Vec3[-4, 0, 13])
      place("geometry", "shape-cylinder", CGLM::Vec3[-1, 0, 13])
      place("geometry", "shape-hexagon", CGLM::Vec3[2, 0, 13])
      place("geometry", "shape-slope", CGLM::Vec3[5, 0, 13])
      place("geometry", "shape-triangular-prism", CGLM::Vec3[8, 0, 13])
      place("geometry", "shape-hollow-cylinder", CGLM::Vec3[11, 0, 13])
      place("geometry", "shape-hollow-hexagon", CGLM::Vec3[-13, 0, 13])
    end

    def self.create_building
      bx, bz = 9, 9

      place("buildings", "wall", CGLM::Vec3[bx, 0, bz + 0.4], rotation: CGLM::Vec3[0, -90, 0])
      place("buildings", "wall-window-medium", CGLM::Vec3[bx + 1, 0, bz + 0.4], rotation: CGLM::Vec3[0, -90, 0])
      place("buildings", "wall-corner", CGLM::Vec3[bx + 2, 0, bz], rotation: CGLM::Vec3[0, 90, 0])
      place("buildings", "wall", CGLM::Vec3[bx + 2.4, 0, bz - 1])
      place("buildings", "wall-doorway", CGLM::Vec3[bx + 2.4, 0, bz - 2])

      place("props", "crate-color", CGLM::Vec3[bx + 0.3, 0, bz], rotation: CGLM::Vec3[0, 20, 0])
      place("buildings", "pipe", CGLM::Vec3[bx + 1.8, 0, bz + 0.2])
      place("indicators", "lever-single", CGLM::Vec3[bx + 2, 0, bz - 1.5])
      place("props", "coin", CGLM::Vec3[bx + 1, 0.5, bz - 1], components: [BobAndSpin.create])
    end

    def self.create_bloom_spheres
      hdr_colours = [
        CGLM::Vec3[1.0, 0.085, 0.085],  # red
        CGLM::Vec3[0.085, 1.0, 0.085],  # green
        CGLM::Vec3[0.085, 0.085, 1.5],  # blue
        CGLM::Vec3[1.0, 0.85, 0.085],   # amber
        CGLM::Vec3[1.0, 0.085, 0.85],   # pink
        CGLM::Vec3[0.085, 0.85, 1.0],   # cyan
        CGLM::Vec3[1.0, 1.0, 1.0],    # white
      ]
      hdr_colours.each_with_index do |colour, i|
        # colour: flat HDR colour, pumped above 1.0 so bloom post-processing makes them glow
        mat = Engine::Material.create(shader: Engine::Shader.colour)
        mat.set_vec3("colour", colour * 4.5)
        mat.set_float("roughness", 1.0)

        pos = CGLM::Vec3[-13, 2, -8 + i * 3]

        Engine::StandardObjects::Sphere.create(
          pos: pos,
          material: mat
        )

        Engine::GameObject.create(
          name: "Bloom Light #{i}",
          pos: pos,
          components: [
            Engine::Components::PointLight.create(
              range: 8,
              colour: colour * 0.08
            )
          ])
      end
    end

    # -- Helpers --

    def self.place(category, name, pos, rotation: CGLM::Vec3[0, 0, 0], scale: CGLM::Vec3[1, 1, 1], components: [])
      Engine::GameObject.create(
        name: name,
        pos: pos,
        rotation: rotation,
        scale: scale,
        components: [
          Engine::Components::MeshRenderer.create(
            mesh: Engine::Mesh.for("assets/#{category}/#{name}"),
            material: colormap
          ),
          *components
        ])
    end

    # -- Materials --

    def self.colormap
      @colormap ||= begin
        # default: UV-mapped models using a shared colour palette texture
        mat = Engine::Material.create(shader: Engine::Shader.default)
        mat.set_vec3("baseColour", CGLM::Vec3[1, 1, 1])
        mat.set_texture("image", Engine::Texture.for("assets/textures/colormap.png"))
        mat.set_float("ambientStrength", AMBIENT_STRENGTH)
        mat.set_float("specularStrength", 0.1)
        mat.set_float("roughness", 1.0)
        mat
      end
    end
  end
end
