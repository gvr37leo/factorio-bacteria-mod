script.on_event(defines.events.on_built_entity, function(event)
  local entity = event.entity
  if entity and entity.valid then
    game.print("Built: " .. entity.name)
  end
end)