require "ruby_rpg"
require_relative "components/camera_controller"
require_relative "components/bob_and_spin"

require_relative "showcase/scenery"
require_relative "showcase/props"

Engine.start do
  Engine::Cursor.disable

  Rendering::RenderPipeline.set_skybox_colors(
    ground: CGLM::Vec3[0.1, 0.1, 0.3],
    horizon: CGLM::Vec3[0.7, 0.8, 0.9],
    sky: CGLM::Vec3[0.3, 0.5, 0.8],
    ground_y: -0.1,
    horizon_y: 0.0,
    sky_y: 0.3
  )

  Rendering::PostProcessingEffect.add(
    Rendering::PostProcessingEffect.ssao(power: 1.4)
  )
  Rendering::PostProcessingEffect.add(
    Rendering::PostProcessingEffect.ssr(
      max_ray_distance: 15.0,
      ray_offset: 0.05,
      thickness: 0.25

    )
  )
  Rendering::PostProcessingEffect.add(
    Rendering::PostProcessingEffect.bloom(blur_scale: 3.0)
  )

  Engine::GameObject.create(
    name: "Camera",
    pos: CGLM::Vec3[0, 1, 8],
    rotation: CGLM::Vec3[0, 0, 0],
    components: [
      Engine::Components::PerspectiveCamera.create(fov: 45.0, aspect: 1920.0 / 1080.0, near: 0.1, far: 50.0),
      CameraController.create
    ])

  Showcase::Scenery.create
  Showcase::Props.create_platform
  Showcase::Props.create_light_display
  Showcase::Props.create_shapes_gallery
  Showcase::Props.create_building
  Showcase::Props.create_bloom_spheres
end
