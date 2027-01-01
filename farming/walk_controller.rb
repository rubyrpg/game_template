class WalkController < Engine::Component
  ROTATION_SPEED = 0.2
  MOVE_SPEED = 2
  MAX_PITCH = 89

  MIN_X = -5.0
  MAX_X = 5.0
  MIN_Z = -5.0
  MAX_Z = 5.0

  def start
    euler = game_object.euler_angles
    @pitch = euler[0]
    @yaw = euler[1]
    @fixed_y = game_object.pos[1]
  end

  def update(delta_time)
    mouse_delta = Engine::Input.mouse_delta

    @yaw += mouse_delta[0] * ROTATION_SPEED
    @pitch += mouse_delta[1] * ROTATION_SPEED
    @pitch = @pitch.clamp(-MAX_PITCH, MAX_PITCH)

    game_object.rotation = CGLM::Quat.from_euler(CGLM::Vec3[@pitch, @yaw, 0], degrees: true)

    speed = MOVE_SPEED
    speed *= 3 if Engine::Input.key?(Engine::Input::KEY_LEFT_SHIFT)

    move = CGLM::Vec3[0, 0, 0]

    if Engine::Input.key?(Engine::Input::KEY_A)
      move -= game_object.right
    end
    if Engine::Input.key?(Engine::Input::KEY_D)
      move += game_object.right
    end
    if Engine::Input.key?(Engine::Input::KEY_W)
      fwd = CGLM::Vec3[game_object.forward[0], 0, game_object.forward[2]].normalize
      move -= fwd
    end
    if Engine::Input.key?(Engine::Input::KEY_S)
      fwd = CGLM::Vec3[game_object.forward[0], 0, game_object.forward[2]].normalize
      move += fwd
    end

    new_pos = game_object.pos + move * speed * delta_time
    new_pos = CGLM::Vec3[
      new_pos[0].clamp(MIN_X, MAX_X),
      @fixed_y,
      new_pos[2].clamp(MIN_Z, MAX_Z)
    ]
    game_object.pos = new_pos
  end
end
