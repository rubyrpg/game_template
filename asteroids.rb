require "ruby_rpg"
require_relative "asteroids/ship_engine"
require_relative "asteroids/wrap_around"
require_relative "asteroids/score_text"
require_relative "asteroids/ship"
require_relative "asteroids/asteroid"
require_relative "asteroids/shield"
require_relative "asteroids/explosion"
require_relative "asteroids/bullet"
require_relative "asteroids/scene"

Engine.start do
  Engine::Cursor.disable

  Rendering::RenderPipeline.set_skybox_colors(
    ground: CGLM::Vec3[0, 0, 0],
    horizon: CGLM::Vec3[0, 0, 0],
    sky: CGLM::Vec3[0, 0, 0]
  )

  Asteroids::Scene.create
end
